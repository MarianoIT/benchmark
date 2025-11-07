#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <signal.h>
#include <errno.h>
#include <pthread.h>

#define PORT 5508
#define BUFFER_SIZE 1024
#define MAX_CONNECTIONS 128
#define THREAD_POOL_SIZE 8
#define QUEUE_SIZE 64

// HTTP response template
const char* http_response = 
    "HTTP/1.1 200 OK\r\n"
    "Content-Type: text/plain\r\n"
    "Content-Length: 12\r\n"
    "Connection: close\r\n"
    "\r\n"
    "Hello World!";

// Thread pool and queue structures
typedef struct {
    int client_sockets[QUEUE_SIZE];
    int front;
    int rear;
    int count;
    pthread_mutex_t mutex;
    pthread_cond_t cond;
} client_queue_t;

typedef struct {
    pthread_t threads[THREAD_POOL_SIZE];
    client_queue_t queue;
    int shutdown;
} thread_pool_t;

volatile int running = 1;
thread_pool_t pool;

void signal_handler(int sig) {
    running = 0;
    // Signal all worker threads to shutdown
    pool.shutdown = 1;
    pthread_cond_broadcast(&pool.queue.cond);
}

void handle_client(int client_socket) {
    char buffer[BUFFER_SIZE];
    ssize_t bytes_read;
    
    // Read request (we don't need to parse it for this simple server)
    bytes_read = recv(client_socket, buffer, BUFFER_SIZE - 1, 0);
    if (bytes_read > 0) {
        buffer[bytes_read] = '\0';
        
        // Send HTTP response
        send(client_socket, http_response, strlen(http_response), 0);
    }
    
    close(client_socket);
}

// Add client to queue
void enqueue_client(client_queue_t* queue, int client_socket) {
    pthread_mutex_lock(&queue->mutex);
    
    if (queue->count < QUEUE_SIZE) {
        queue->client_sockets[queue->rear] = client_socket;
        queue->rear = (queue->rear + 1) % QUEUE_SIZE;
        queue->count++;
        pthread_cond_signal(&queue->cond);
    } else {
        // Queue full, close connection
        close(client_socket);
    }
    
    pthread_mutex_unlock(&queue->mutex);
}

// Get client from queue
int dequeue_client(client_queue_t* queue) {
    int client_socket = -1;
    
    pthread_mutex_lock(&queue->mutex);
    
    while (queue->count == 0 && !pool.shutdown) {
        pthread_cond_wait(&queue->cond, &queue->mutex);
    }
    
    if (queue->count > 0) {
        client_socket = queue->client_sockets[queue->front];
        queue->front = (queue->front + 1) % QUEUE_SIZE;
        queue->count--;
    }
    
    pthread_mutex_unlock(&queue->mutex);
    return client_socket;
}

// Worker thread function
void* worker_thread(void* arg) {
    while (!pool.shutdown) {
        int client_socket = dequeue_client(&pool.queue);
        
        if (client_socket != -1) {
            handle_client(client_socket);
        }
    }
    return NULL;
}

// Initialize thread pool
int init_thread_pool() {
    // Initialize queue
    pool.queue.front = 0;
    pool.queue.rear = 0;
    pool.queue.count = 0;
    pool.shutdown = 0;
    
    if (pthread_mutex_init(&pool.queue.mutex, NULL) != 0) {
        perror("Mutex initialization failed");
        return -1;
    }
    
    if (pthread_cond_init(&pool.queue.cond, NULL) != 0) {
        perror("Condition variable initialization failed");
        pthread_mutex_destroy(&pool.queue.mutex);
        return -1;
    }
    
    // Create worker threads
    for (int i = 0; i < THREAD_POOL_SIZE; i++) {
        if (pthread_create(&pool.threads[i], NULL, worker_thread, NULL) != 0) {
            perror("Thread creation failed");
            return -1;
        }
    }
    
    return 0;
}

// Cleanup thread pool
void cleanup_thread_pool() {
    pool.shutdown = 1;
    
    // Wake up all threads
    pthread_cond_broadcast(&pool.queue.cond);
    
    // Wait for all threads to finish
    for (int i = 0; i < THREAD_POOL_SIZE; i++) {
        pthread_join(pool.threads[i], NULL);
    }
    
    // Close any remaining client sockets
    pthread_mutex_lock(&pool.queue.mutex);
    while (pool.queue.count > 0) {
        int client_socket = pool.queue.client_sockets[pool.queue.front];
        close(client_socket);
        pool.queue.front = (pool.queue.front + 1) % QUEUE_SIZE;
        pool.queue.count--;
    }
    pthread_mutex_unlock(&pool.queue.mutex);
    
    pthread_mutex_destroy(&pool.queue.mutex);
    pthread_cond_destroy(&pool.queue.cond);
}

int main() {
    int server_socket, client_socket;
    struct sockaddr_in server_addr, client_addr;
    socklen_t client_addr_len = sizeof(client_addr);
    
    // Setup signal handling
    signal(SIGINT, signal_handler);
    signal(SIGTERM, signal_handler);
    
    // Initialize thread pool
    if (init_thread_pool() != 0) {
        fprintf(stderr, "Failed to initialize thread pool\n");
        return 1;
    }
    
    // Create socket
    server_socket = socket(AF_INET, SOCK_STREAM, 0);
    if (server_socket == -1) {
        perror("Socket creation failed");
        cleanup_thread_pool();
        return 1;
    }
    
    // Set socket options to reuse address
    int opt = 1;
    if (setsockopt(server_socket, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt)) < 0) {
        perror("setsockopt failed");
        close(server_socket);
        cleanup_thread_pool();
        return 1;
    }
    
    // Setup server address
    memset(&server_addr, 0, sizeof(server_addr));
    server_addr.sin_family = AF_INET;
    server_addr.sin_addr.s_addr = INADDR_ANY;
    server_addr.sin_port = htons(PORT);
    
    // Bind socket
    if (bind(server_socket, (struct sockaddr*)&server_addr, sizeof(server_addr)) == -1) {
        perror("Bind failed");
        close(server_socket);
        cleanup_thread_pool();
        return 1;
    }
    
    // Listen for connections
    if (listen(server_socket, MAX_CONNECTIONS) == -1) {
        perror("Listen failed");
        close(server_socket);
        cleanup_thread_pool();
        return 1;
    }
    
    // Startup messages removed for production-like setup
    
    // Main server loop
    while (running) {
        client_socket = accept(server_socket, (struct sockaddr*)&client_addr, &client_addr_len);
        
        if (client_socket == -1) {
            if (errno == EINTR) {
                // Interrupted by signal, continue if still running
                continue;
            }
            perror("Accept failed");
            break;
        }
        
        // Add client to thread pool queue
        enqueue_client(&pool.queue, client_socket);
    }
    
    close(server_socket);
    cleanup_thread_pool();
    return 0;
}