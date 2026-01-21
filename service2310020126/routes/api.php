<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ArtikelController;
use App\Http\Controllers\WisataController;

Route::apiResource('artikels', ArtikelController::class);
Route::apiResource('wisatas', WisataController::class);

