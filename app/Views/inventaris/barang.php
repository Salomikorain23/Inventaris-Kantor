<?= $this->include('layouts/header'); ?>

<div class="text-center mb-4">
    <h1 class="h3 text-gray-800 font-weight-bold">Data Barang Inventaris</h1>
    <p class="text-muted">Halaman untuk menampilkan daftar barang yang tercatat di inventaris kantor.</p>
</div>

<a href="<?= base_url('dashboard') ?>" class="btn btn-secondary mb-3">Kembali</a>

<!-- Notifikasi flash message -->
<?php if (session()->getFlashdata('success')): ?>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <?= session()->getFlashdata('success') ?>
        <button type="button" class="close" data-dismiss="alert">&times;</button>
    </div>
<?php endif; ?>

<h2 class="h5 mb-3">Tambah Data Barang</h2>
<form action="<?= base_url('barang/tambah') ?>" method="post">
    <div class="form-group">
        <label>Nama Barang</label>
        <input type="text" name="nama_barang" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Kategori</label>
        <input type="text" name="kategori" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Jumlah</label>
        <input type="number" name="jumlah" class="form-control" required>
    </div>
    <div class="form-group">
        <label>Kondisi</label>
        <select name="kondisi" class="form-control" required>
            <option value="">-- Pilih Kondisi --</option>
            <option value="Baik">Baik</option>
            <option value="Rusak">Rusak</option>
        </select>
    </div>
    <button type="submit" class="btn btn-primary mt-2">Simpan</button>
</form>

<hr>

<h5 class="mb-3">Daftar Barang</h5>

<!-- Form Filter Kondisi -->
<form method="get" action="<?= base_url('/barang') ?>" class="mb-3">
    <label for="kondisi">Filter Kondisi:</label>
    <select name="kondisi" id="kondisi" onchange="this.form.submit()" class="form-control" style="width:200px; display:inline-block;">
        <option value="">-- Semua --</option>
        <option value="Baik" <?= (isset($kondisi_terpilih) && $kondisi_terpilih == 'Baik') ? 'selected' : '' ?>>Baik</option>
        <option value="Rusak" <?= (isset($kondisi_terpilih) && $kondisi_terpilih == 'Rusak') ? 'selected' : '' ?>>Rusak</option>
    </select>
</form>

<table class="table table-bordered">
    <thead class="thead-light">
        <tr>
            <th>No</th>
            <th>Nama Barang</th>
            <th>Kategori</th>
            <th>Jumlah</th>
            <th>Kondisi</th>
            <th>Aksi</th>
        </tr>
    </thead>
    <tbody>
        <?php $no = 1;
        foreach ($barang as $b): ?>
            <tr>
                <td><?= $no++ ?></td>
                <td><?= esc($b['nama_barang']) ?></td>
                <td><?= esc($b['kategori']) ?></td>
                <td><?= esc($b['jumlah']) ?></td>
                <td><?= esc($b['kondisi']) ?></td>
                <td>
                    <a href="<?= base_url('barang/edit/' . $b['id']) ?>" class="btn btn-sm btn-warning">Edit</a>
                    <a href="<?= base_url('barang/hapus/' . $b['id']) ?>" class="btn btn-sm btn-danger" onclick="return confirm('Yakin ingin menghapus data ini?')">Hapus</a>
                </td>
            </tr>
        <?php endforeach; ?>
    </tbody>
</table>

<?= $this->include('layouts/footer'); ?>