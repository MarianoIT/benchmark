const http = require('http');

const PORT = 5514;
const RESPONSE = 'Hello World!';

const server = http.createServer((req, res) => {
    res.writeHead(200, {
        'Content-Type': 'text/plain',
        'Content-Length': Buffer.byteLength(RESPONSE)
    });
    res.end(RESPONSE);
});

server.listen(PORT, '0.0.0.0', () => {
    // Startup message removed for production-like setup
});

// Graceful shutdown
process.on('SIGINT', () => {
    server.close(() => {
        process.exit(0);
    });
});