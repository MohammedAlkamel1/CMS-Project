<?php
$path = rawurldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?? '/');
$path = '/' . ltrim($path, '/');
$fullPath = __DIR__ . $path;

if ($path === '/api' || substr($path, 0, 5) === '/api/') {
    require __DIR__ . '/api/index.php';
    return true;
}

if ($path !== '/' && file_exists($fullPath)) {
    return false;
}

if ($path !== '/' && preg_match('/\.(js|css|png|jpg|jpeg|gif|ico|svg|webp|wasm)$/i', $path)) {
    http_response_code(404);
    return true;
}

require __DIR__ . '/index.php';
return true;
