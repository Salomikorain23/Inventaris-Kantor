<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */

// Route publik (login, register)
$routes->get('/', 'Register::index');
$routes->get('/login', 'Auth::login');
$routes->post('/proses-login', 'Auth::prosesLogin');
$routes->get('/logout', 'Auth::logout');
$routes->get('/register', 'Register::index');
$routes->post('/register/proses', 'Register::proses');
$routes->get('/ubah-password', 'Auth::ubahPassword');
$routes->post('/proses-ubah-password', 'Auth::prosesUbahPassword');

// Group khusus Admin
$routes->group('', ['filter' => 'role', 'arguments' => ['admin']], function ($routes) {
    // Dashboard
    $routes->get('/dashboard', 'Dashboard::index');

    // Barang
    $routes->get('/barang', 'Inventaris::barang');
    $routes->post('/barang/tambah', 'Inventaris::tambahBarang');
    $routes->get('/barang/edit/(:num)', 'Inventaris::editBarang/$1');
    $routes->post('/barang/update/(:num)', 'Inventaris::updateBarang/$1');
    $routes->get('/barang/hapus/(:num)', 'Inventaris::hapusBarang/$1');

    // Peminjaman
    $routes->get('/peminjaman', 'Inventaris::peminjaman');
    $routes->post('/peminjaman/tambah', 'Inventaris::tambahPeminjaman');
    $routes->get('/peminjaman/edit/(:num)', 'Inventaris::editPeminjaman/$1');
    $routes->post('/peminjaman/update/(:num)', 'Inventaris::updatePeminjaman/$1');
    $routes->get('/peminjaman/hapus/(:num)', 'Inventaris::hapusPeminjaman/$1');

    // Pengembalian
    $routes->get('/pengembalian', 'Inventaris::pengembalian');
    $routes->post('/pengembalian/tambah', 'Inventaris::tambahPengembalian');
    $routes->get('/pengembalian/edit/(:num)', 'Inventaris::editPengembalian/$1');
    $routes->post('/pengembalian/update/(:num)', 'Inventaris::updatePengembalian/$1');
    $routes->get('/pengembalian/hapus/(:num)', 'Inventaris::hapusPengembalian/$1');

    // Log Aktivitas
    $routes->get('/log', 'Log::index');

    // Profil
    $routes->get('/profil', 'Profil::index');
    $routes->get('/profil/edit', 'Profil::edit');
    $routes->post('/profil/update', 'Profil::update');
});

// Group khusus Manajer
$routes->group('', ['filter' => 'role', 'arguments' => ['manajer']], function ($routes) {
    // Dashboard
    $routes->get('/dashboard', 'Dashboard::index');

    // Laporan
    $routes->get('/laporan', 'Laporan::index');
    $routes->post('/laporan/verifikasi', 'Laporan::verifikasi');

    // Profil
    $routes->get('/profil', 'Profil::index');
    $routes->get('/profil/edit', 'Profil::edit');
    $routes->post('/profil/update', 'Profil::update');
});

// Matikan AutoRoute
$routes->setAutoRoute(false);
