<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman_detail');

require_once '../config/database.php';

// 1. QUERY DATA
$query = "SELECT 
            d.*, 
            p.id_pengiriman as id_parent,
            p.nomor_resi, 
            p.nama_pengirim, 
            p.nama_penerima, 
            p.status 
          FROM pengiriman_detail d
          JOIN pengiriman p ON d.id_pengiriman = p.id_pengiriman
          ORDER BY p.id_pengiriman DESC, d.id_detail ASC";

$result = mysqli_query($connection, $query);

// 2. GROUPING DATA
$data_grouped = [];
if (mysqli_num_rows($result) > 0) {
    while ($row = mysqli_fetch_assoc($result)) {
        $id_parent = $row['id_parent'];
        if (!isset($data_grouped[$id_parent])) {
            $data_grouped[$id_parent] = [
                'info' => [
                    'nomor_resi' => $row['nomor_resi'],
                    'nama_pengirim' => $row['nama_pengirim'],
                    'nama_penerima' => $row['nama_penerima'],
                    'status' => $row['status']
                ],
                'items' => []
            ];
        }
        $data_grouped[$id_parent]['items'][] = $row;
    }
}
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<style>
    .cursor-pointer { cursor: pointer; }
    .accordion-toggle.collapsed .bi-chevron-down { transform: rotate(0deg); transition: 0.3s; }
    .accordion-toggle:not(.collapsed) .bi-chevron-down { transform: rotate(180deg); transition: 0.3s; }
    .child-row { background-color: rgba(255, 255, 255, 0.02) !important; }
    .hover-highlight:hover { background-color: rgba(0, 243, 255, 0.05) !important; }
</style>

<div class="d-flex justify-content-between align-items-center mb-4">
    <h4 class="fw-bold text-white mb-0">
        <i class="bi bi-box-seam me-2"></i> DATA DETAIL BARANG
    </h4>
    <a href="add.php" class="btn btn-primary">
        <i class="bi bi-plus-lg me-1"></i> TAMBAH BARANG
    </a>
</div>

<div class="card">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table align-middle mb-0">
                <thead class="text-nowrap bg-dark text-white">
                    <tr>
                        <th class="ps-4">No</th>
                        <th>Nomor Resi</th>
                        <th>Pengirim</th>
                        <th>Penerima</th>
                        <th>Jumlah Item</th>
                        <th>Status</th>
                        <th class="text-end pe-4">Aksi</th>
                    </tr>
                </thead>
                <tbody class="border-top-0">
                    <?php if (!empty($data_grouped)): ?>
                        <?php $no = 1; foreach ($data_grouped as $id_pengiriman => $group): ?>
                            
                            <tr class="accordion-toggle collapsed hover-highlight">
                                
                                <td class="ps-4 text-muted small cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <?= $no++ ?>
                                </td>
                                <td class="fw-bold text-info font-monospace cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <i class="bi bi-chevron-down me-2 text-muted"></i>
                                    <?= $group['info']['nomor_resi'] ?>
                                </td>
                                <td class="text-white cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <?= htmlspecialchars($group['info']['nama_pengirim']) ?>
                                </td>
                                <td class="text-white cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <?= htmlspecialchars($group['info']['nama_penerima']) ?>
                                </td>
                                
                                <td class="cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <span class="badge bg-secondary bg-opacity-25 text-secondary border border-secondary">
                                        <?= count($group['items']) ?> Barang
                                    </span>
                                </td>

                                <td class="cursor-pointer" data-bs-toggle="collapse" data-bs-target="#collapse-<?= $id_pengiriman ?>">
                                    <?php 
                                        $statusColor = 'secondary';
                                        if($group['info']['status'] == 'proses') $statusColor = 'info';
                                        if($group['info']['status'] == 'dikirim') $statusColor = 'warning';
                                        if($group['info']['status'] == 'selesai') $statusColor = 'success';
                                    ?>
                                    <span class="badge rounded-pill bg-<?= $statusColor ?> bg-opacity-25 text-<?= $statusColor ?> border border-<?= $statusColor ?>">
                                        <?= strtoupper($group['info']['status']) ?>
                                    </span>
                                </td>
                                
                                <td class="text-end pe-4">
                                    <a href="delete_complete.php?id_pengiriman=<?= $id_pengiriman ?>" 
                                       class="btn btn-sm btn-danger shadow-sm" 
                                       onclick="return confirm('PERINGATAN: Yakin ingin menghapus Paket <?= $group['info']['nomor_resi'] ?>? \n\nSemua barang di dalamnya juga akan terhapus permanen!')"
                                       title="Hapus Seluruh Paket & Barang">
                                        <i class="bi bi-trash-fill me-1"></i> Hapus Paket
                                    </a>
                                </td>
                            </tr>

                            <tr>
                                <td colspan="7" class="p-0 border-0">
                                    <div class="collapse" id="collapse-<?= $id_pengiriman ?>">
                                        <div class="p-3 child-row border-bottom border-secondary">
                                            
                                            <table class="table table-sm table-borderless mb-0 w-100">
                                                <thead>
                                                    <tr class="text-muted small border-bottom border-secondary" style="opacity: 0.6;">
                                                        <th class="ps-4">Foto</th>
                                                        <th>Nama Barang</th>
                                                        <th>Berat (Kg)</th>
                                                        <th class="text-end">Opsi Item</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <?php foreach ($group['items'] as $item): ?>
                                                    <tr>
                                                        <td class="ps-4 py-2" style="width: 80px;">
                                                            <?php if (!empty($item['foto_barang'])): ?>
                                                                <img src="../uploads/<?= $item['foto_barang'] ?>" class="rounded border border-secondary" style="width: 40px; height: 40px; object-fit: cover;">
                                                            <?php else: ?>
                                                                <div class="bg-dark rounded d-flex align-items-center justify-content-center text-muted border border-secondary" style="width: 40px; height: 40px;">
                                                                    <i class="bi bi-image"></i>
                                                                </div>
                                                            <?php endif; ?>
                                                        </td>
                                                        <td class="text-white py-2 align-middle"><?= htmlspecialchars($item['nama_barang']) ?></td>
                                                        <td class="text-info py-2 align-middle font-monospace"><?= htmlspecialchars($item['berat_kg']) ?> Kg</td>
                                                        
                                                        <td class="text-end py-2 align-middle">
                                                            <div class="btn-group">
                                                                <a href="detail.php?id=<?= $item['id_detail'] ?>" class="btn btn-sm btn-dark text-info border-0" title="Lihat Detail"><i class="bi bi-eye"></i></a>
                                                                <a href="edit.php?id=<?= $item['id_detail'] ?>" class="btn btn-sm btn-dark text-warning border-0" title="Edit Barang"><i class="bi bi-pencil"></i></a>
                                                                <a href="delete.php?id=<?= $item['id_detail'] ?>" class="btn btn-sm btn-dark text-danger border-0" onclick="return confirm('Hapus item barang ini saja?')" title="Hapus Barang Ini"><i class="bi bi-trash"></i></a>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                    <?php endforeach; ?>
                                                </tbody>
                                            </table>
                                            
                                        </div>
                                    </div>
                                </td>
                            </tr>
                            
                        <?php endforeach; ?>
                    <?php else: ?>
                        <tr>
                            <td colspan="7" class="text-center py-5 text-muted fst-italic">
                                <i class="bi bi-inbox fs-1 d-block mb-2"></i> Belum ada data.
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