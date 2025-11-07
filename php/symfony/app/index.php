<?php

// Simple Symfony-like API endpoint
header('Content-Type: text/plain');
header('Content-Length: 12');

// Simulate Symfony routing (simplified)
$method = $_SERVER['REQUEST_METHOD'];
$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

// Symfony-style controller action
class HelloController {
    public function index() {
        return 'Hello World!';
    }
}

// Simple dispatcher
if ($path === '/' && $method === 'GET') {
    $controller = new HelloController();
    echo $controller->index();
} else {
    http_response_code(404);
    echo 'Not Found';
}

exit(0);
?>