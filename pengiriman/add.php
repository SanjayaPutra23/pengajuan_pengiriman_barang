<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman');

require_once '../config/database.php';

$error = $success = '';

// Fungsi Generate Nomor Resi Otomatis
function generateResi() {
    return 'RESI-' . date('Ymd') . '-' . strtoupper(substr(uniqid(), -4));
}

$auto_resi = generateResi(); 

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nomor_resi     = trim($_POST['nomor_resi'] ?? '');
    $nama_pengirim  = trim($_POST['nama_pengirim'] ?? ''); // <--- BARU
    $nama_penerima  = trim($_POST['nama_penerima'] ?? '');
    $no_telepon     = trim($_POST['no_telepon'] ?? '');
    $alamat_tujuan  = trim($_POST['alamat_tujuan'] ?? '');
    $tanggal_input  = trim($_POST['tanggal_pengajuan'] ?? '');
    $status         = trim($_POST['status'] ?? 'pending');

    // Validasi
    if (empty($nama_pengirim) || empty($nama_penerima) || empty($alamat_tujuan) || empty($no_telepon)) {
        $error = "Semua kolom (Pengirim, Penerima, Telepon, Alamat) wajib diisi.";
    }

    if (!$error) {
        // Query Insert (Tambahkan nama_pengirim)
        $query = "INSERT INTO pengiriman (nomor_resi, nama_pengirim, nama_penerima, no_telepon, alamat_tujuan, tanggal_pengajuan, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        if ($stmt = mysqli_prepare($connection, $query)) {
            // "sssssss" -> 7 string
            mysqli_stmt_bind_param($stmt, "sssssss", $nomor_resi, $nama_pengirim, $nama_penerima, $no_telepon, $alamat_tujuan, $tanggal_input, $status);

            if (mysqli_stmt_execute($stmt)) {
                $success = "Data pengiriman berhasil disimpan.";
                echo "<script>
                    setTimeout(function() {
                        window.location.href = 'index.php';
                    }, 1500);
                </script>";
            } else {
                $error = "Gagal menyimpan: " . mysqli_error($connection);
            }
            mysqli_stmt_close($stmt);
        } else {
            $error = "Gagal prepare statement: " . mysqli_error($connection);
        }
    }
}
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="card">
    <div class="card-header d-flex align-items-center">
        <i class="bi bi-box-seam me-2"></i>
        <h5 class="mb-0">INPUT PENGIRIMAN BARU</h5>
    </div>
    
    <div class="card-body">
        
        <?php if ($error): ?>
            <?= showAlert($error, 'danger') ?>
        <?php endif; ?>
        <?php if ($success): ?>
            <?= showAlert($success, 'success') ?>
        <?php endif; ?>

        <form method="POST">
            
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label text-muted small text-uppercase">Nomor Resi</label>
                    <input type="text" name="nomor_resi" class="form-control" value="<?= htmlspecialchars($auto_resi) ?>" readonly style="background: rgba(0,0,0,0.2); cursor: not-allowed;">
                </div>
                
                <div class="col-md-6 mb-3">
                    <label class="form-label text-muted small text-uppercase">Tanggal Pengajuan</label>
                    <input type="datetime-local" name="tanggal_pengajuan" class="form-control" value="<?= date('Y-m-d\TH:i') ?>" required>
                </div>
            </div>

            <hr class="border-secondary my-4">

            <div class="mb-3">
                <label class="form-label text-info">Nama Pengirim <span class="text-danger">*</span></label>
                <input type="text" name="nama_pengirim" class="form-control" placeholder="Nama orang/toko pengirim..." required>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">Nama Penerima <span class="text-danger">*</span></label>
                    <input type="text" name="nama_penerima" class="form-control" placeholder="Contoh: Budi Santoso" required>
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">No. Telepon Penerima <span class="text-danger">*</span></label>
                    <input type="text" inputmode="numeric" pattern="[0-9]*" name="no_telepon" class="form-control" placeholder="08xxxxxxxxxx" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label text-info">Alamat Tujuan <span class="text-danger">*</span></label>
                <textarea name="alamat_tujuan" class="form-control" rows="3" placeholder="Jalan, Kota, Kode Pos..." required></textarea>
            </div>

            <div class="mb-4">
                <label class="form-label text-muted small text-uppercase">Status Awal</label>
                <select name="status" class="form-select">
                    <option value="pending" selected>Pending</option>
                    <option value="proses">Proses</option>
                    <option value="dikirim">Dikirim</option>
                    <option value="selesai">Selesai</option>
                </select>
            </div>

            <div class="d-flex gap-2 pt-2 border-top border-secondary">
                <button type="submit" class="btn btn-primary px-4">
                    <i class="bi bi-save me-1"></i> SIMPAN DATA
                </button>
                <a href="index.php" class="btn btn-outline-light px-4">Batal</a>
            </div>

        </form>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>