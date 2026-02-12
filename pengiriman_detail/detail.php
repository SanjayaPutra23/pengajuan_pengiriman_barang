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

// 1. QUERY UTAMA: Ambil detail barang yang sedang dipilih
$query = "SELECT 
            d.*, 
            p.nomor_resi, 
            p.nama_pengirim, 
            p.nama_penerima, 
            p.no_telepon, 
            p.alamat_tujuan, 
            p.status 
          FROM pengiriman_detail d
          JOIN pengiriman p ON d.id_pengiriman = p.id_pengiriman
          WHERE d.id_detail = ?";

$stmt = mysqli_prepare($connection, $query);
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$data = mysqli_fetch_assoc($result);

if (!$data) {
    echo "<script>alert('Data tidak ditemukan!'); window.location='index.php';</script>";
    exit;
}

// 2. QUERY TAMBAHAN: Ambil daftar barang lain dalam satu RESI yang sama (untuk Dropdown)
$current_id_pengiriman = $data['id_pengiriman'];
$queryList = "SELECT id_detail, nama_barang FROM pengiriman_detail WHERE id_pengiriman = ? ORDER BY id_detail ASC";
$stmtList = mysqli_prepare($connection, $queryList);
mysqli_stmt_bind_param($stmtList, "i", $current_id_pengiriman);
mysqli_stmt_execute($stmtList);
$resultList = mysqli_stmt_get_result($stmtList);

?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="row justify-content-center">
    <div class="col-lg-10">
        
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="fw-bold text-white"><i class="bi bi-info-circle me-2"></i> RINCIAN BARANG</h4>
            <a href="index.php" class="btn btn-outline-light"><i class="bi bi-arrow-left"></i> Kembali</a>
        </div>

        <div class="card mb-4" style="background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1);">
            <div class="card-body py-2 d-flex align-items-center">
                <label class="text-info me-3 small text-nowrap fw-bold">LIHAT BARANG LAIN DI RESI INI:</label>
                <select class="form-select form-select-sm bg-dark text-white border-secondary" 
                        onchange="window.location.href='detail.php?id='+this.value">
                    <?php while($item = mysqli_fetch_assoc($resultList)): ?>
                        <?php $selected = ($item['id_detail'] == $id) ? 'selected' : ''; ?>
                        <option value="<?= $item['id_detail'] ?>" <?= $selected ?>>
                            <?= htmlspecialchars($item['nama_barang']) ?>
                        </option>
                    <?php endwhile; ?>
                </select>
            </div>
        </div>

        <div class="row g-4">
            
            <div class="col-md-5">
                <div class="card h-100 text-center p-3">
                    <div class="card-header bg-transparent border-0 text-info fw-bold mb-2">FOTO FISIK BARANG</div>
                    <div class="card-body d-flex align-items-center justify-content-center bg-dark bg-opacity-25 rounded border border-secondary" style="min-height: 300px;">
                        <?php if (!empty($data['foto_barang'])): ?>
                            <img src="../uploads/<?= htmlspecialchars($data['foto_barang']) ?>" 
                                 class="img-fluid rounded shadow-lg" 
                                 style="max-height: 400px; object-fit: contain; border: 1px solid var(--neon-blue);">
                        <?php else: ?>
                            <div class="text-white fst-italic">
                                <i class="bi bi-image fs-1 d-block mb-2"></i>
                                Tidak ada foto diupload
                            </div>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <div class="col-md-7">
                <div class="card h-100">
                    <div class="card-header">
                        <i class="bi bi-card-list me-2"></i> INFORMASI LENGKAP
                    </div>
                    <div class="card-body">
                        
                        <h6 class="text-neon border-bottom border-secondary pb-2 mb-3">DATA BARANG</h6>
                        
                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Nama Barang</div>
                            <div class="col-8 fw-bold text-white fs-5"><?= htmlspecialchars($data['nama_barang']) ?></div>
                        </div>
                        
                        <div class="row mb-4">
                            <div class="col-4 text-white small text-uppercase">Berat</div>
                            <div class="col-8 text-white"><?= htmlspecialchars($data['berat_kg']) ?> Kg</div>
                        </div>

                        <h6 class="text-warning border-bottom border-secondary pb-2 mb-3 mt-4">TERKAIT PENGIRIMAN</h6>

                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Nomor Resi</div>
                            <div class="col-8 text-info font-monospace"><?= htmlspecialchars($data['nomor_resi']) ?></div>
                        </div>
                        
                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Pengirim</div>
                            <div class="col-8 text-white"><?= htmlspecialchars($data['nama_pengirim']) ?></div>
                        </div>

                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Penerima</div>
                            <div class="col-8 text-white fw-bold"><?= htmlspecialchars($data['nama_penerima']) ?></div>
                        </div>
                        
                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">No. Telepon</div>
                            <div class="col-8 text-white font-monospace"><?= htmlspecialchars($data['no_telepon']) ?></div>
                        </div>

                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Alamat</div>
                            <div class="col-8 text-white small"><?= nl2br(htmlspecialchars($data['alamat_tujuan'])) ?></div>
                        </div>

                        <div class="row mb-2">
                            <div class="col-4 text-white small text-uppercase">Status Paket</div>
                            <div class="col-8">
                                <span class="badge border border-light text-white bg-opacity-10 bg-white">
                                    <?= strtoupper($data['status']) ?>
                                </span>
                            </div>
                        </div>

                    </div>
                    
                    <div class="card-footer d-flex justify-content-end gap-2 bg-transparent border-top border-secondary">
                        <a href="edit.php?id=<?= $data['id_detail'] ?>" class="btn btn-sm btn-warning">
                            <i class="bi bi-pencil"></i> Edit Barang
                        </a>
                        <a href="delete.php?id=<?= $data['id_detail'] ?>" class="btn btn-sm btn-danger" onclick="return confirm('Hapus permanen?')">
                            <i class="bi bi-trash"></i> Hapus
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>