<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman');

require_once '../config/database.php';

// Ambil ID dari URL
$id = (int) ($_GET['id'] ?? 0);
if (!$id) redirect('index.php');

// SELECT DATA (Tambahkan nama_pengirim, no_telepon)
$stmt = mysqli_prepare($connection, "SELECT id_pengiriman, nomor_resi, nama_pengirim, nama_penerima, no_telepon, alamat_tujuan, tanggal_pengajuan, status FROM `pengiriman` WHERE id_pengiriman = ?");
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$pengiriman = mysqli_fetch_assoc($result);
mysqli_stmt_close($stmt);

if (!$pengiriman) {
    redirect('index.php');
}

$error = $success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Ambil input user
    $nomor_resi_post    = trim($_POST['nomor_resi'] ?? '');
    $nama_pengirim_post = trim($_POST['nama_pengirim'] ?? ''); // <--- BARU
    $nama_penerima_post = trim($_POST['nama_penerima'] ?? '');
    $no_telepon_post    = trim($_POST['no_telepon'] ?? '');
    $alamat_tujuan_post = trim($_POST['alamat_tujuan'] ?? '');
    $tanggal_post       = trim($_POST['tanggal_pengajuan'] ?? '');
    $status_post        = trim($_POST['status'] ?? '');

    if (empty($nama_penerima_post) || empty($nama_pengirim_post)) {
        $error = "Nama Pengirim dan Penerima wajib diisi.";
    }

    if (!$error) {
        // UPDATE QUERY
        $query = "UPDATE `pengiriman` SET 
                  `nomor_resi` = ?, 
                  `nama_pengirim` = ?, 
                  `nama_penerima` = ?, 
                  `no_telepon` = ?, 
                  `alamat_tujuan` = ?, 
                  `tanggal_pengajuan` = ?, 
                  `status` = ? 
                  WHERE `id_pengiriman` = ?";
                  
        $stmt = mysqli_prepare($connection, $query);
        // "sssssssi" -> 7 string, 1 int
        mysqli_stmt_bind_param($stmt, "sssssssi", $nomor_resi_post, $nama_pengirim_post, $nama_penerima_post, $no_telepon_post, $alamat_tujuan_post, $tanggal_post, $status_post, $id);

        if (mysqli_stmt_execute($stmt)) {
            $success = "Pengiriman berhasil diperbarui.";
            
            // Refresh data
            mysqli_stmt_close($stmt);
            $stmt = mysqli_prepare($connection, "SELECT * FROM `pengiriman` WHERE id_pengiriman = ?");
            mysqli_stmt_bind_param($stmt, "i", $id);
            mysqli_stmt_execute($stmt);
            $pengiriman = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));
            
            echo "<script>
                setTimeout(function() {
                    window.location.href = 'index.php';
                }, 1500);
            </script>";
        } else {
            $error = "Gagal memperbarui: " . mysqli_error($connection);
        }
        mysqli_stmt_close($stmt);
    }
}
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="card">
    <div class="card-header d-flex align-items-center">
        <i class="bi bi-pencil-square me-2"></i>
        <h5 class="mb-0">EDIT DATA PENGIRIMAN</h5>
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
                <div class="col-md-4 mb-3">
                    <label class="form-label text-muted small">ID SYSTEM</label>
                    <input type="text" class="form-control" value="#<?= $pengiriman['id_pengiriman'] ?>" disabled style="background: rgba(0,0,0,0.2);">
                </div>

                <div class="col-md-8 mb-3">
                    <label class="form-label text-info">Nomor Resi</label>
                    <input type="text" name="nomor_resi" class="form-control" value="<?= htmlspecialchars($pengiriman['nomor_resi']) ?>">
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label text-info">Nama Pengirim</label>
                <input type="text" name="nama_pengirim" class="form-control" value="<?= htmlspecialchars($pengiriman['nama_pengirim']) ?>" placeholder="Nama Pengirim..." required>
            </div>

            <hr class="border-secondary my-3">

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">Nama Penerima</label>
                    <input type="text" name="nama_penerima" class="form-control" value="<?= htmlspecialchars($pengiriman['nama_penerima']) ?>" required>
                </div>
                
                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">No. Telepon</label>
                    <input type="text" inputmode="numeric" pattern="[0-9]*" name="no_telepon" class="form-control" value="<?= htmlspecialchars($pengiriman['no_telepon']) ?>" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label text-info">Alamat Tujuan</label>
                <textarea name="alamat_tujuan" class="form-control" rows="3"><?= htmlspecialchars($pengiriman['alamat_tujuan']) ?></textarea>
            </div>

            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">Tanggal Pengajuan</label>
                    <input type="datetime-local" name="tanggal_pengajuan" class="form-control" value="<?= $pengiriman['tanggal_pengajuan'] ? date('Y-m-d\TH:i', strtotime($pengiriman['tanggal_pengajuan'])) : '' ?>">
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label text-info">Status</label>
                    <select name="status" class="form-select">
                        <option value="pending" <?= $pengiriman['status'] === 'pending' ? 'selected' : '' ?>>Pending</option>
                        <option value="proses" <?= $pengiriman['status'] === 'proses' ? 'selected' : '' ?>>Proses</option>
                        <option value="dikirim" <?= $pengiriman['status'] === 'dikirim' ? 'selected' : '' ?>>Dikirim</option>
                        <option value="selesai" <?= $pengiriman['status'] === 'selesai' ? 'selected' : '' ?>>Selesai</option>
                    </select>
                </div>
            </div>
            
            <div class="d-flex gap-2 mt-3 pt-3 border-top border-secondary">
                <button type="submit" class="btn btn-primary px-4">
                    <i class="bi bi-arrow-repeat me-1"></i> UPDATE DATA
                </button>
                <a href="index.php" class="btn btn-outline-light px-4">Kembali</a>
            </div>
        </form>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>