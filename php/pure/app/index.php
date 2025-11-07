<?php

// Simple PHP HTTP server
header('Content-Type: text/plain');
header('Content-Length: 12');

// Always return Hello World! regardless of the route
echo 'Hello World!';

// Terminate execution
exit(0);
?>