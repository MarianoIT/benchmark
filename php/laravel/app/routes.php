<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return response('Hello World!', 200)
        ->header('Content-Type', 'text/plain')
        ->header('Content-Length', '12');
});
