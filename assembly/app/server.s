.section .data
http_response:
    .ascii "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\nContent-Length: 12\r\n\r\nHello World!"
    http_response_len = . - http_response

sockaddr:
    .word 2                     # AF_INET
    .word 0x8515                # port 5509 (network byte order)
    .long 0                     # INADDR_ANY
    .space 8

.section .bss
    .lcomm server_fd, 8

.section .text
    .globl _start

_start:
    # socket(AF_INET, SOCK_STREAM, 0)
    mov $41, %rax
    mov $2, %rdi
    mov $1, %rsi
    xor %rdx, %rdx
    syscall
    mov %rax, server_fd

    # setsockopt(SO_REUSEADDR)
    mov $54, %rax
    mov server_fd, %rdi
    mov $1, %rsi
    mov $2, %rdx
    push $1
    mov %rsp, %r10
    mov $4, %r8
    syscall
    add $8, %rsp

    # bind()
    mov $49, %rax
    mov server_fd, %rdi
    mov $sockaddr, %rsi
    mov $16, %rdx
    syscall

    # listen()
    mov $50, %rax
    mov server_fd, %rdi
    mov $1024, %rsi
    syscall

accept_loop:
    # accept()
    mov $43, %rax
    mov server_fd, %rdi
    xor %rsi, %rsi
    xor %rdx, %rdx
    syscall
    
    test %rax, %rax
    js accept_loop
    
    mov %rax, %rdi
    
    # write()
    mov $1, %rax
    mov $http_response, %rsi
    mov $http_response_len, %rdx
    syscall
    
    # close()
    mov $3, %rax
    syscall
    
    jmp accept_loop