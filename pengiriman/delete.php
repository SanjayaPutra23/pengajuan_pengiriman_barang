<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman');

require_once '../config/database.php';

$id = (int) ($_GET['id'] ?? 0);
$success = $error = '';

// Proses Hapus
if ($id) {
    // Cek apakah data ada
    $check = mysqli_query($connection, "SELECT id_pengiriman FROM pengiriman WHERE id_pengiriman = $id");
    if (mysqli_num_rows($check) > 0) {
        
        $stmt = mysqli_prepare($connection, "DELETE FROM `pengiriman` WHERE id_pengiriman = ?");
        mysqli_stmt_bind_param($stmt, "i", $id);
        
        if (mysqli_stmt_execute($stmt)) {
            $success = "Data pengiriman berhasil dihapus.";
        } else {
            $error = "Gagal menghapus: " . mysqli_error($connection);
        }
        mysqli_stmt_close($stmt);
        
    } else {
        $error = "Data tidak ditemukan.";
    }
} else {
    redirect('index.php');
}
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="row justify-content-center mt-5">
    <div class="col-md-6">
        <div class="card text-center">
            <div class="card-body py-5">
                <?php if ($success): ?>
                    <div class="mb-3">
                        <i class="bi bi-check-circle-fill text-success" style="font-size: 4rem; text-shadow: 0 0 20px #00ff9d;"></i>
                    </div>
                    <h4 class="text-white fw-bold">BERHASIL DIHAPUS</h4>
                    <p class="text-muted"><?= $success ?></p>
                    <div class="text-neon small mt-3">Mengalihkan kembali...</div>
                    
                    <script>
                        setTimeout(function() {
                            window.location.href = 'index.php';
                        }, 1000);
                    </script>
                    
                <?php else: ?>
                    <div class="mb-3">
                        <i class="bi bi-x-circle-fill text-danger" style="font-size: 4rem; text-shadow: 0 0 20px red;"></i>
                    </div>
                    <h4 class="text-white fw-bold">GAGAL MENGHAPUS</h4>
                    <p class="text-danger"><?= $error ?></p>
                    <a href="index.php" class="btn btn-outline-light mt-3">Kembali</a>
                <?php endif; ?>
            </div>
        </div>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>