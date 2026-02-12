<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman_detail');

require_once '../config/database.php';

$id = (int) ($_GET['id'] ?? 0);
$success = $error = '';

if ($id) {
    // 1. Ambil Nama File Foto Dulu (Sebelum data dihapus)
    $stmt = mysqli_prepare($connection, "SELECT foto_barang FROM `pengiriman_detail` WHERE id_detail = ?");
    mysqli_stmt_bind_param($stmt, "i", $id);
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);
    $row = mysqli_fetch_assoc($result);
    mysqli_stmt_close($stmt);

    if ($row) {
        // 2. Hapus Data dari Database
        $stmtDelete = mysqli_prepare($connection, "DELETE FROM `pengiriman_detail` WHERE id_detail = ?");
        mysqli_stmt_bind_param($stmtDelete, "i", $id);
        
        if (mysqli_stmt_execute($stmtDelete)) {
            $success = "Item barang berhasil dihapus permanen.";
            
            // 3. Hapus File Fisik di Folder Uploads (Jika ada)
            if (!empty($row['foto_barang'])) {
                $filePath = '../uploads/' . $row['foto_barang'];
                if (file_exists($filePath)) {
                    unlink($filePath); 
                }
            }
        } else {
            $error = "Gagal menghapus data database.";
        }
        mysqli_stmt_close($stmtDelete);
    } else {
        $error = "Data barang tidak ditemukan.";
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
                        <i class="bi bi-trash3-fill text-danger" style="font-size: 4rem; text-shadow: 0 0 20px #dc3545;"></i>
                    </div>
                    <h4 class="text-white fw-bold">ITEM TERHAPUS</h4>
                    <p class="text-muted"><?= $success ?></p>
                    <div class="small text-info mt-2">File foto juga telah dibersihkan.</div>
                    
                    <script>
                        setTimeout(function() {
                            window.location.href = 'index.php';
                        }, 1000);
                    </script>
                    
                <?php else: ?>
                    <div class="mb-3">
                        <i class="bi bi-exclamation-triangle-fill text-warning" style="font-size: 4rem;"></i>
                    </div>
                    <h4 class="text-white fw-bold">ERROR</h4>
                    <p class="text-danger"><?= $error ?></p>
                    <a href="index.php" class="btn btn-outline-light mt-3">Kembali</a>
                <?php endif; ?>
            </div>
        </div>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>