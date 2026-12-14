<?php

use App\Controllers\HelloController;
Flight::route('GET /', [HelloController::class, 'index']);
Flight::route('GET /login', [HelloController::class, 'index']);
