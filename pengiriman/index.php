<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman');

require_once '../config/database.php';

// Ambil semua data pengiriman urut dari yang terbaru
$query = "SELECT * FROM pengiriman ORDER BY id_pengiriman DESC";
$result = mysqli_query($connection, $query);
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="fw-bold text-white mb-0">
        <i class="bi bi-truck me-2"></i> DATA PENGIRIMAN
    </h4>
    <a href="add.php" class="btn btn-primary">
        <i class="bi bi-plus-lg me-1"></i> INPUT BARU
    </a>
</div>

<div class="card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="text-nowrap">
                    <tr>
                        <th class="ps-4">No</th>
                        <th>Resi</th>
                        <th>Pengirim</th> <th>Penerima</th>
                        <th>No. Telepon</th> <th style="width: 25%;">Alamat Tujuan</th>
                        <th>Tanggal</th>
                        <th>Status</th>
                        <th class="text-center">Aksi</th>
                    </tr>
                </thead>
                <tbody class="border-top-0">
                    <?php if (mysqli_num_rows($result) > 0): ?>
                        <?php $no = 1; while($row = mysqli_fetch_assoc($result)): ?>
                        <tr>
                            <td class="ps-4 text-info small"><?= $no++ ?></td>
                            
                            <td class="fw-bold text-info font-monospace">
                                <?= $row['nomor_resi'] ?>
                            </td>

                            <td class="text-white">
                                <?= htmlspecialchars($row['nama_pengirim']) ?>
                            </td>

                            <td class="fw-bold text-white">
                                <?= htmlspecialchars($row['nama_penerima']) ?>
                            </td>

                            <td class="text-info small font-monospace">
                                <?= htmlspecialchars($row['no_telepon']) ?>
                            </td>

                            <td class="text-info small text-truncate" style="max-width: 200px;" title="<?= htmlspecialchars($row['alamat_tujuan']) ?>">
                                <?= htmlspecialchars(substr($row['alamat_tujuan'], 0, 50)) . (strlen($row['alamat_tujuan']) > 50 ? '...' : '') ?>
                            </td>

                            <td class="text-info small">
                                <?= date('d/m/Y H:i', strtotime($row['tanggal_pengajuan'])) ?>
                            </td>

                            <td>
                                <?php 
                                    $statusColor = 'secondary'; // Default pending
                                    if($row['status'] == 'proses') $statusColor = 'info';
                                    if($row['status'] == 'dikirim') $statusColor = 'warning';
                                    if($row['status'] == 'selesai') $statusColor = 'success';
                                ?>
                                <span class="badge rounded-pill bg-<?= $statusColor ?> bg-opacity-25 text-<?= $statusColor ?> border border-<?= $statusColor ?>">
                                    <?= strtoupper($row['status']) ?>
                                </span>
                            </td>

                            <td class="text-center">
                                <div class="d-flex justify-content-center gap-1">
                                    <a href="cetak.php?id=<?= $row['id_pengiriman'] ?>" target="_blank" class="btn btn-sm btn-outline-light" title="Cetak Nota">
                                        <i class="bi bi-printer"></i>
                                    </a>

                                    <a href="edit.php?id=<?= $row['id_pengiriman'] ?>" class="btn btn-outline-warning btn-sm" title="Edit">
                                        <i class="bi bi-pencil"></i>
                                    </a>
                                    
                                    <a href="delete.php?id=<?= $row['id_pengiriman'] ?>" class="btn btn-outline-danger btn-sm" onclick="return confirm('Yakin hapus pengiriman ini? Data barang didalamnya juga akan terhapus.')" title="Hapus">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <?php endwhile; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="9" class="text-center py-5 text-muted fst-italic">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                Belum ada data pengiriman.
                            </td>
                        </tr>
                    <?php endif; ?>
                </tbody>
            </table>
        </div>
    </div>
</div>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>