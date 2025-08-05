<?= $this->include('layouts/header'); ?>

<div class="text-center mb-4">
    <h1 class="h3 text-gray-800 font-weight-bold">Data Pengembalian Barang</h1>
    <p class="text-muted">Halaman untuk mencatat dan melihat data pengembalian barang dari peminjam.</p>
</div>

<a href="<?= base_url('dashboard') ?>" class="btn btn-secondary mb-3">Kembali</a>

<h2 class="h4 mb-4">Data Pengembalian Barang</h2>

<form action="<?= base_url('pengembalian/tambah') ?>" method="post">
    <div class="form-group">
        <label>Nama Peminjam</label>
        <input type="text" name="nama_peminjam" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Nama Barang</label>
        <input type="text" name="nama_barang" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Tanggal Pinjam</label>
        <input type="date" name="tanggal_pinjam" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Tanggal Kembali</label>
        <input type="date" name="tanggal_kembali" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Kondisi Barang</label>
        <select name="kondisi_barang" class="form-control" required>
            <option value="">-- Pilih Kondisi --</option>
            <option value="Baik">Baik</option>
            <option value="Rusak">Rusak</option>
        </select>
    </div>
    <button type="submit" class="btn btn-primary mt-2">Simpan</button>
</form>

<hr>

<h5 class="mt-4">Daftar Pengembalian</h5>

<!-- ✅ Filter Kondisi -->
<form method="get" class="form-inline mb-3">
    <label class="mr-2">Filter Kondisi:</label>
    <select name="kondisi" class="form-control mr-2">
        <option value="">-- Semua --</option>
        <option value="Baik" <?= (isset($kondisi_terpilih) && $kondisi_terpilih === 'Baik') ? 'selected' : '' ?>>Baik</option>
        <option value="Rusak" <?= (isset($kondisi_terpilih) && $kondisi_terpilih === 'Rusak') ? 'selected' : '' ?>>Rusak</option>
    </select>
    <button type="submit" class="btn btn-primary">Tampilkan</button>
</form>

<table class="table table-bordered">
    <thead>
        <tr>
            <th>No</th>
            <th>Nama Peminjam</th>
            <th>Nama Barang</th>
            <th>Tanggal Pinjam</th>
            <th>Tanggal Kembali</th>
            <th>Kondisi</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        <?php $no = 1;
        foreach ($pengembalian as $p): ?>
            <tr>
                <td><?= $no++ ?></td>
                <td><?= esc($p['nama_peminjam']) ?></td>
                <td><?= esc($p['nama_barang']) ?></td>
                <td><?= esc($p['tanggal_pinjam']) ?></td>
                <td><?= esc($p['tanggal_kembali']) ?></td>
                <td><?= esc($p['kondisi_barang']) ?></td>
                <td>
                    <a href="<?= base_url('pengembalian/edit/' . $p['id']) ?>" class="btn btn-sm btn-warning">Edit</a>
                    <a href="<?= base_url('pengembalian/hapus/' . $p['id']) ?>" class="btn btn-sm btn-danger" onclick="return confirm('Yakin ingin menghapus?')">Hapus</a>
                </td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>

<?= $this->include('layouts/footer'); ?>