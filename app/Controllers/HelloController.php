<?php

namespace App\Controllers;

use App\Models\Hello;
use Flight;

class HelloController
{
    public function index(): void
    {
        $user = (new Hello(Flight::db()))->findMereo();
        Flight::render('index', ['user' => $user]);
    }
}
