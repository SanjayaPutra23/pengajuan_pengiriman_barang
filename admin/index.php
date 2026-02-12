<?php
// ==========================================
// 1. SETUP & SECURITY
// ==========================================
ini_set('session.cookie_httponly', 1);
ini_set('session.cookie_secure', 0); 
ini_set('session.use_strict_mode', 1);
session_start();

require_once '../lib/auth.php';
require_once '../lib/functions.php';
require_once '../config/database.php'; // WAJIB: Koneksi Database

requireAuth();
// Cek level admin
if (getUserRole() !== 'admin') {
    redirect('../login.php');
}

// ==========================================
// 2. AMBIL DATA DARI DATABASE (Real-time)
// ==========================================

// A. Hitung Total Pengiriman
$q1 = mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman");
$total_pengiriman = mysqli_fetch_assoc($q1)['total'];

// B. Hitung Total Item Barang
$q2 = mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman_detail");
$total_barang = mysqli_fetch_assoc($q2)['total'];

// C. Ambil Data Statistik Status (Untuk Grafik)
// Kita query manual satu-satu agar urutan arraynya pasti untuk chart
$total_pending = mysqli_fetch_assoc(mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman WHERE status='pending'"))['total'];
$total_proses  = mysqli_fetch_assoc(mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman WHERE status='proses'"))['total'];
$total_dikirim = mysqli_fetch_assoc(mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman WHERE status='dikirim'"))['total'];
$total_selesai = mysqli_fetch_assoc(mysqli_query($connection, "SELECT COUNT(*) as total FROM pengiriman WHERE status='selesai'"))['total'];

// D. Ambil 5 Pengiriman Terbaru (Untuk Tabel Cepat)
$q4 = mysqli_query($connection, "SELECT * FROM pengiriman ORDER BY id_pengiriman DESC LIMIT 5");
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h2 class="fw-bold" style="color: var(--neon-blue);">Dashboard Overview</h2>
        <p class="text-white">Pantauan data real-time logistics.</p>
    </div>
    <div class="badge bg-transparent border border-light p-2 text-white">
        <?= date('d M Y') ?>
    </div>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-3">
        <div class="card h-100 text-center p-3">
            <h6 class="text-white text-uppercase small">Total Pengiriman</h6>
            <h1 class="fw-bold text-white mb-0"><?= $total_pengiriman ?? 0 ?></h1>
        </div>
    </div>
    
    <div class="col-md-3">
        <div class="card h-100 text-center p-3" style="border-color: var(--neon-blue) !important;">
            <h6 class="text-uppercase small" style="color: var(--neon-blue);">Paket Barang</h6>
            <h1 class="fw-bold text-white mb-0"><?= $total_barang ?? 0 ?></h1>
        </div>
    </div>
    
    <div class="col-md-3">
        <div class="card h-100 text-center p-3">
            <h6 class="text-danger text-uppercase small">Pending</h6>
            <h1 class="fw-bold text-white mb-0"><?= $total_pending ?? 0 ?></h1>
        </div>
    </div>
    
    <div class="col-md-3">
        <div class="card h-100 text-center p-3">
            <h6 class="text-success text-uppercase small">Selesai</h6>
            <h1 class="fw-bold text-white mb-0"><?= $total_selesai ?? 0 ?></h1>
        </div>
    </div>
</div>

<div class="row g-3">
    <div class="col-lg-4">
        <div class="card h-100">
            <div class="card-header text-info fw-bold">Statistik Status</div>
            <div class="card-body d-flex justify-content-center align-items-center">
                <div style="width: 250px; height: 250px;">
                    <canvas id="neonChart"></canvas>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-8">
        <div class="card h-100">
            <div class="card-header d-flex justify-content-between">
                <span class="text-info fw-bold">Transaksi Terbaru</span>
                <a href="../pengiriman/index.php" class="text-decoration-none small" style="color: var(--neon-blue);">View All &rarr;</a>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th>Resi</th>
                                <th>Pengirim</th> <th>Penerima</th>
                                <th class="text-end pe-3">Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if(mysqli_num_rows($q4) > 0): ?>
                                <?php while($row = mysqli_fetch_assoc($q4)): ?>
                                    <tr>
                                        <td style="color: var(--neon-blue);" class="fw-bold font-monospace">
                                            <?= $row['nomor_resi'] ?>
                                        </td>
                                        
                                        <td class="text-white small">
                                            <?= htmlspecialchars($row['nama_pengirim']) ?>
                                        </td>

                                        <td class="text-white fw-bold small">
                                            <?= htmlspecialchars($row['nama_penerima']) ?>
                                        </td>
                                        
                                        <td class="text-end pe-3">
                                            <?php 
                                                $statusColor = 'secondary';
                                                if($row['status'] == 'proses') $statusColor = 'info';
                                                if($row['status'] == 'dikirim') $statusColor = 'warning';
                                                if($row['status'] == 'selesai') $statusColor = 'success';
                                            ?>
                                            <span class="badge border border-<?= $statusColor ?> text-<?= $statusColor ?> bg-transparent">
                                                <?= strtoupper($row['status']) ?>
                                            </span>
                                        </td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="4" class="text-center text-muted py-4">Belum ada data transaksi.</td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
const ctx = document.getElementById('neonChart').getContext('2d');
new Chart(ctx, {
    type: 'doughnut',
    data: {
        labels: ['Pending', 'Proses', 'Dikirim', 'Selesai'],
        datasets: [{
            data: [<?= $total_pending ?>, <?= $total_proses ?>, <?= $total_dikirim ?>, <?= $total_selesai ?>],
            backgroundColor: ['#6c757d', '#00f3ff', '#bc13fe', '#00ff9d'], // Warna Neon
            borderColor: '#090a0f', // Border mengikuti warna background body
            borderWidth: 2
        }]
    },
    options: {
        responsive: true,
        plugins: { 
            legend: { 
                position: 'bottom',
                labels: { color: 'white', boxWidth: 10, font: { size: 10 } } 
            } 
        }
    }
});
</script>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>