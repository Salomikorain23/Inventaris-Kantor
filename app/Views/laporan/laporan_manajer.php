<?= $this->include('layouts/header'); ?>

<div class="text-center mb-4">
    <h1 class="h3 text-gray-800 font-weight-bold">Laporan Inventaris</h1>
    <p class="text-muted">Halaman ini berisi rekap laporan kegiatan barang seperti masuk, keluar dan peminjaman.</p>
</div>

<a href="<?= base_url('dashboard') ?>" class="btn btn-secondary mb-3">Kembali</a>

<table class="table table-bordered">
    <thead>
        <tr>
            <th>Total Barang</th>
            <th>Barang Masuk</th>
            <th>Barang Keluar</th>
            <th>Total Peminjaman</th>
            <th>Total Pengembalian</th>
            <th>Status Verifikasi</th>
            <th>Diverifikasi Oleh</th>
            <th>Tanggal Verifikasi</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td><?= esc($laporan['total_barang']) ?></td>
            <td><?= esc($laporan['barang_masuk']) ?></td>
            <td><?= esc($laporan['barang_keluar']) ?></td>
            <td><?= esc($laporan['total_peminjaman']) ?></td>
            <td><?= esc($laporan['total_pengembalian']) ?></td>
            <td>
                <?= ($laporan['status_verifikasi'] === 'sudah') ? '<span class="badge badge-success">Terverifikasi</span>' : '<span class="badge badge-warning">Belum Diverifikasi</span>' ?>
            </td>
            <td><?= esc($laporan['diverifikasi_oleh'] ?? '-') ?></td>
            <td><?= esc($laporan['tanggal_verifikasi'] ?? '-') ?></td>
            <td>
                <?php if ($laporan['status_verifikasi'] !== 'sudah') : ?>
                    <form action="<?= base_url('laporan/verifikasi') ?>" method="post">
                        <button type="submit" class="btn btn-success btn-sm" onclick="return confirm('Verifikasi laporan ini?')">Verifikasi</button>
                    </form>
                <?php else : ?>
                    <span class="text-muted">✓</span>
                <?php endif; ?>
            </td>
        </tr>
    </tbody>
</table>

<?= $this->include('layouts/footer'); ?>