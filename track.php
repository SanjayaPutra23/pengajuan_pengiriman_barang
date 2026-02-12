<?php
session_start();
require_once 'config/database.php';

// Logic Pencarian
$resi = $_GET['resi'] ?? '';
$data = null;
$items = [];

if ($resi) {
    // 1. Ambil Data Pengiriman
    $query = "SELECT * FROM pengiriman WHERE nomor_resi = ?";
    $stmt = mysqli_prepare($connection, $query);
    mysqli_stmt_bind_param($stmt, "s", $resi);
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);
    $data = mysqli_fetch_assoc($result);
    mysqli_stmt_close($stmt);

    // 2. Ambil Barang-barangnya
    if ($data) {
        $queryItems = "SELECT * FROM pengiriman_detail WHERE id_pengiriman = ?";
        $stmtItems = mysqli_prepare($connection, $queryItems);
        mysqli_stmt_bind_param($stmtItems, "i", $data['id_pengiriman']);
        mysqli_stmt_execute($stmtItems);
        $resultItems = mysqli_stmt_get_result($stmtItems);
        while ($row = mysqli_fetch_assoc($resultItems)) {
            $items[] = $row;
        }
        mysqli_stmt_close($stmtItems);
    }
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lacak Paket - K4 Logistics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Rajdhani:wght@300;500;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --neon-blue: #00f3ff;
            --neon-purple: #bc13fe;
            --dark-bg: #090a0f;
            --glass-bg: rgba(255, 255, 255, 0.05);
        }
        body {
            background-color: var(--dark-bg);
            color: #fff;
            font-family: 'Rajdhani', sans-serif;
            min-height: 100vh;
        }
        .glass-card {
            background: var(--glass-bg);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0, 243, 255, 0.1);
        }
        .form-control {
            background: rgba(0, 0, 0, 0.5);
            border: 1px solid var(--neon-blue);
            color: white;
        }
        .form-control:focus {
            background: rgba(0, 0, 0, 0.7);
            color: white;
            box-shadow: 0 0 10px var(--neon-blue);
            border-color: var(--neon-blue);
        }
        
        /* TIMELINE STYLE */
        .timeline {
            position: relative;
            margin-top: 30px;
        }
        .timeline-item {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            opacity: 0.3; /* Default redup */
        }
        .timeline-item.active {
            opacity: 1; /* Nyala kalau status tercapai */
        }
        .timeline-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: #222;
            border: 2px solid #555;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            z-index: 2;
        }
        .timeline-item.active .timeline-icon {
            background: var(--neon-blue);
            border-color: var(--neon-blue);
            color: #000;
            box-shadow: 0 0 15px var(--neon-blue);
        }
        .timeline-line {
            position: absolute;
            left: 20px;
            top: 20px;
            bottom: 40px;
            width: 2px;
            background: #333;
            z-index: 1;
        }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center py-5">

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                
                <div class="text-center mb-4">
                    <h2 class="fw-bold" style="font-family: 'Orbitron', sans-serif; color: var(--neon-blue); text-shadow: 0 0 10px var(--neon-blue);">
                        K4 LOGISTICS
                    </h2>
                    <p class="text-muted">Tracking System</p>
                </div>

                <div class="glass-card p-4 mb-4">
                    <form action="" method="GET" class="d-flex gap-2">
                        <input type="text" name="resi" class="form-control" placeholder="Masukkan Nomor Resi (Cth: RESI-2026...)" value="<?= htmlspecialchars($resi) ?>" required>
                        <button type="submit" class="btn btn-info fw-bold">LACAK</button>
                    </form>
                    <div class="text-center mt-3">
                        <a href="login.php" class="text-decoration-none text-info small hover-neon" id="resiInput">&larr; Kembali ke Login</a>
                    </div>
                </div>

                <?php if ($resi): ?>
                    <?php if ($data): ?>
                        <div class="glass-card p-4">
                            <h5 class="border-bottom border-secondary pb-2 mb-3 text-info">
                                Status Pengiriman
                            </h5>

                            <div class="row mb-4">
                                <div class="col-6">
                                    <small class="text-info d-block">PENERIMA</small>
                                    <span class="fw-bold fs-5"><?= htmlspecialchars($data['nama_penerima']) ?></span>
                                </div>
                                <div class="col-6 text-end">
                                    <small class="text-info d-block">STATUS TERKINI</small>
                                    <span class="badge bg-warning text-dark fs-6"><?= strtoupper($data['status']) ?></span>
                                </div>
                            </div>

                            <div class="timeline position-relative">
                                <div class="timeline-line"></div>
                                
                                <?php 
                                    // Logika Status Aktif
                                    $s = $data['status'];
                                    $active1 = true; // Pending selalu lewat
                                    $active2 = ($s == 'proses' || $s == 'dikirim' || $s == 'selesai');
                                    $active3 = ($s == 'dikirim' || $s == 'selesai');
                                    $active4 = ($s == 'selesai');
                                ?>

                                <div class="timeline-item <?= $active1 ? 'active' : '' ?>">
                                    <div class="timeline-icon"><i class="bi bi-box-seam"></i></div>
                                    <div>
                                        <div class="fw-bold">Pesanan Dibuat (Pending)</div>
                                        <div class="small text-info">Data resi telah diinput ke sistem.</div>
                                    </div>
                                </div>
                                
                                <div class="timeline-item <?= $active2 ? 'active' : '' ?>">
                                    <div class="timeline-icon"><i class="bi bi-gear-wide-connected"></i></div>
                                    <div>
                                        <div class="fw-bold">Diproses di Gudang</div>
                                        <div class="small text-info">Barang sedang dikemas/disiapkan.</div>
                                    </div>
                                </div>

                                <div class="timeline-item <?= $active3 ? 'active' : '' ?>">
                                    <div class="timeline-icon"><i class="bi bi-truck"></i></div>
                                    <div>
                                        <div class="fw-bold">Sedang Dikirim</div>
                                        <div class="small text-info">Kurir sedang menuju alamat tujuan.</div>
                                    </div>
                                </div>

                                <div class="timeline-item <?= $active4 ? 'active' : '' ?>">
                                    <div class="timeline-icon"><i class="bi bi-check-lg"></i></div>
                                    <div>
                                        <div class="fw-bold">Paket Diterima (Selesai)</div>
                                        <div class="small text-info">Barang sudah sampai di tujuan.</div>
                                    </div>
                                </div>
                            </div>
                            
                            <hr class="border-secondary">

                            <h6 class="text-info mt-3">Isi Paket:</h6>
                            <ul class="list-group list-group-flush bg-transparent">
                                <?php foreach ($items as $item): ?>
                                    <li class="list-group-item bg-transparent text-white border-secondary d-flex justify-content-between px-0">
                                        <span><?= htmlspecialchars($item['nama_barang']) ?></span>
                                        <span class="text-success"><?= $item['berat_kg'] ?> Kg</span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>

                        </div>
                    <?php else: ?>
                        <div class="alert alert-danger glass-card border-danger text-center">
                            <i class="bi bi-exclamation-triangle-fill fs-1 d-block mb-2"></i>
                            Maaf, Nomor Resi <strong><?= htmlspecialchars($resi) ?></strong> tidak ditemukan.
                        </div>
                    <?php endif; ?>
                <?php endif; ?>

            </div>
        </div>
    </div>

</body>
</html>