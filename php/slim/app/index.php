<?php

// Simple Slim-like microframework
header('Content-Type: text/plain');
header('Content-Length: 12');

// Simulate Slim framework (simplified)
class SlimApp {
    private $routes = [];
    
    public function get($pattern, $callback) {
        $this->routes['GET'][$pattern] = $callback;
    }
    
    public function run() {
        $method = $_SERVER['REQUEST_METHOD'];
        $path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
        
        if (isset($this->routes[$method][$path])) {
            $callback = $this->routes[$method][$path];
            echo $callback();
        } else {
            http_response_code(404);
            echo 'Not Found';
        }
    }
}

// Create Slim app
$app = new SlimApp();

// Define route
$app->get('/', function() {
    return 'Hello World!';
});

// Run the application
$app->run();

exit(0);
?>