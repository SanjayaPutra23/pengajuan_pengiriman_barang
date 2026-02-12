<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman_detail');

require_once '../config/database.php';

// Ambil ID dari URL
$id = (int) ($_GET['id'] ?? 0);
if (!$id) redirect('index.php');

// 1. AMBIL DATA LAMA
$stmt = mysqli_prepare($connection, "SELECT * FROM `pengiriman_detail` WHERE id_detail = ?");
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$detail = mysqli_fetch_assoc($result);
mysqli_stmt_close($stmt);

if (!$detail) {
    redirect('index.php');
}

$error = $success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Ambil input
    $id_pengiriman_post = trim($_POST['id_pengiriman'] ?? '');
    $nama_barang_post   = trim($_POST['nama_barang'] ?? '');
    $berat_kg_post      = trim($_POST['berat_kg'] ?? '');
    
    // Logika Ganti Foto
    $foto_final = $detail['foto_barang']; // Default: Pakai foto lama

    // Cek jika ada upload foto baru
    if (!empty($_FILES['foto_barang']['name'])) {
        $uploadDir = '../uploads/';
        $fileName  = $_FILES['foto_barang']['name'];
        $tmpName   = $_FILES['foto_barang']['tmp_name'];
        $ext       = pathinfo($fileName, PATHINFO_EXTENSION);
        
        // Nama file baru
        $newFileName = "barang_" . $id_pengiriman_post . "_" . uniqid() . "." . $ext;
        
        if (move_uploaded_file($tmpName, $uploadDir . $newFileName)) {
            // 1. Set nama file baru ke database
            $foto_final = $newFileName;

            // 2. Hapus foto lama fisik jika ada
            if (!empty($detail['foto_barang']) && file_exists($uploadDir . $detail['foto_barang'])) {
                unlink($uploadDir . $detail['foto_barang']);
            }
        } else {
            $error = "Gagal mengupload foto baru.";
        }
    }

    if (empty($nama_barang_post)) {
        $error = "Nama Barang wajib diisi.";
    }

    if (!$error) {
        $query = "UPDATE `pengiriman_detail` SET 
                  `id_pengiriman` = ?, 
                  `nama_barang` = ?, 
                  `berat_kg` = ?, 
                  `foto_barang` = ? 
                  WHERE `id_detail` = ?";
                  
        $stmt = mysqli_prepare($connection, $query);
        mysqli_stmt_bind_param($stmt, "isdsi", $id_pengiriman_post, $nama_barang_post, $berat_kg_post, $foto_final, $id);

        if (mysqli_stmt_execute($stmt)) {
            $success = "Data berhasil diperbarui.";
            
            mysqli_stmt_close($stmt);
            echo "<script>
                setTimeout(function() {
                    window.location.href = 'index.php';
                }, 1500);
            </script>";
            
            // Update variabel $detail agar tampilan form langsung berubah tanpa refresh
            $detail['nama_barang'] = $nama_barang_post;
            $detail['berat_kg'] = $berat_kg_post;
            $detail['foto_barang'] = $foto_final;

        } else {
            $error = "Gagal memperbarui: " . mysqli_error($connection);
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
        <i class="bi bi-pencil-square me-2"></i>
        <h5 class="mb-0">EDIT RINCIAN BARANG</h5>
    </div>

    <div class="card-body">
        <?php if ($error): ?>
            <?= showAlert($error, 'danger') ?>
        <?php endif; ?>
        <?php if ($success): ?>
            <?= showAlert($success, 'success') ?>
        <?php endif; ?>

        <form method="POST" enctype="multipart/form-data">
            
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label class="form-label text-info small text-uppercase">Id Detail</label>
                    <input type="number" class="form-control" value="<?= $detail['id_detail'] ?>" disabled style="background: rgba(0,0,0,0.2);">
                </div>

                <div class="col-md-6 mb-3">
                    <label class="form-label text-info small text-uppercase">Id Pengiriman</label>
                    <input type="number" name="id_pengiriman" class="form-control" value="<?= $detail['id_pengiriman'] ?>" readonly style="background: rgba(0,0,0,0.2); cursor: not-allowed;">
                </div>
            </div>

            <div class="row">
                <div class="col-md-8 mb-3">
                    <label class="form-label text-info">Nama Barang</label>
                    <input type="text" name="nama_barang" class="form-control" value="<?= htmlspecialchars($detail['nama_barang']) ?>" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label text-info">Berat (Kg)</label>
                    <input type="number" step="0.1" name="berat_kg" class="form-control" value="<?= htmlspecialchars($detail['berat_kg']) ?>">
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label text-info">Foto Barang</label>
                <div class="p-3 border border-secondary rounded mb-2" style="background: rgba(0,0,0,0.2);">
                    
                    <div class="row align-items-start">
                        <div class="col-md-4 text-center border-end border-secondary">
                            <label class="form-label small text-success mb-2">Foto Saat Ini</label>
                            <?php if (!empty($detail['foto_barang'])): ?>
                                <img src="../uploads/<?= htmlspecialchars($detail['foto_barang']) ?>" alt="Foto Lama" class="img-thumbnail bg-transparent border-secondary" style="width: 120px; height: 120px; object-fit: cover;">
                            <?php else: ?>
                                <div class="text-muted small fst-italic py-4">Belum ada foto.</div>
                            <?php endif; ?>
                        </div>

                        <div class="col-md-8 ps-md-4">
                            <label class="form-label small text-success">Upload Foto Baru (Opsional)</label>
                            <input type="file" name="foto_barang" class="form-control mb-2" accept="image/*" id="fotoInput">
                            <div class="form-text text-success small mb-3">Biarkan kosong jika tidak ingin mengganti foto.</div>

                            <div id="previewContainer" class="d-none bg-dark bg-opacity-50 p-2 rounded border border-secondary d-flex align-items-center gap-3">
                                <img id="imagePreview" src="#" alt="Preview Baru" class="img-thumbnail bg-transparent border-info" style="width: 80px; height: 80px; object-fit: cover;">
                                <div>
                                    <span class="text-info small fw-bold">Foto Baru Terpilih</span>
                                    <div class="text-success small" style="font-size: 0.75rem;">Gambar ini akan menggantikan foto lama saat disimpan.</div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>

            <div class="d-flex gap-2 pt-3 border-top border-secondary">
                <button type="submit" class="btn btn-primary px-4">
                    <i class="bi bi-arrow-repeat me-1"></i> SIMPAN PERUBAHAN
                </button>
                <a href="index.php" class="btn btn-outline-light px-4">Batal</a>
            </div>
        </form>
    </div>
</div>

<script>
    document.getElementById('fotoInput').addEventListener('change', function(event) {
        const [file] = event.target.files;
        if (file) {
            const preview = document.getElementById('imagePreview');
            const container = document.getElementById('previewContainer');
            
            preview.src = URL.createObjectURL(file);
            container.classList.remove('d-none'); // Munculkan preview container
            
            preview.onload = function() {
                URL.revokeObjectURL(preview.src);
            }
        } else {
            // Sembunyikan preview jika user batal memilih file
            document.getElementById('previewContainer').classList.add('d-none');
        }
    });
</script>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>