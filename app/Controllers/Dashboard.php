<?php

namespace App\Controllers;

use CodeIgniter\Controller;

class Dashboard extends Controller
{
    public function index()
    {
        $session = session();

        if (!$session->get('logged_in')) {
            return redirect()->to('/login')->with('error', 'Silakan login terlebih dahulu.');
        }

        $role = $session->get('role');

        // Set zona waktu dan data waktu sekarang
        date_default_timezone_set('Asia/Jakarta');
        $data = [
            'totalBarang'     => 180, // opsional: bisa ambil dari model
            'barangMasuk'     => 3,
            'barangKeluar'    => 30,
            'peminjaman'      => 15,
            'pengembalian'    => 10,
            'username'        => $session->get('username'),
            'role'            => $role,
            'tanggalSekarang' => date('d M Y'),
            'waktuSekarang'   => date('H:i:s')
        ];

        if ($role === 'admin') {
            return view('dashboard/dashboard_admin', $data);
        }

        if ($role === 'manajer') {
            return view('dashboard/dashboard_manajer', $data);
        }

        // Jika role tidak dikenali
        return redirect()->to('/login')->with('error', 'Role tidak dikenali.');
    }
}
