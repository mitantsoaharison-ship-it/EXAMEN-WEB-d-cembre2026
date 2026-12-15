<?php
    use App\Controllers\Controller;

    Flight::route('GET /tournee/@action=s', [Controller::class, 'showForm']);