<?php

namespace App\Filters;

use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use CodeIgniter\Filters\FilterInterface;

class Role implements FilterInterface
{
    public function before(RequestInterface $request, $arguments = null)
    {
        $session = session();

        // Cek apakah sudah login
        if (!$session->get('logged_in')) {
            return redirect()->to('/login')->with('error', 'Silakan login terlebih dahulu.');
        }

        // Ambil role dari session
        $userRole = $session->get('role');

        // Debug: Hapus ini nanti
        // dd([$userRole, $arguments]);

        // Cek apakah role sesuai dengan parameter route
        if (!empty($arguments) && !in_array($userRole, $arguments)) {
            return redirect()->to('/login')->with('error', 'Akses ditolak.');
        }

        // Jika lolos, lanjut ke controller
    }

    public function after(RequestInterface $request, ResponseInterface $response, $arguments = null)
    {
        // Tidak digunakan
    }
}
