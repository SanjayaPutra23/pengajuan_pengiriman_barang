<?php
session_start();
require_once '../lib/auth.php';
require_once '../config/database.php';

requireAuth();

$id = $_GET['id'] ?? 0;

// AMBIL DATA LENGKAP
$query = "SELECT * FROM pengiriman WHERE id_pengiriman = ?";
$stmt = mysqli_prepare($connection, $query);
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$data = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));

// AMBIL DETAIL BARANG
$items = [];
$queryItems = "SELECT * FROM pengiriman_detail WHERE id_pengiriman = ?";
$stmtItems = mysqli_prepare($connection, $queryItems);
mysqli_stmt_bind_param($stmtItems, "i", $id);
mysqli_stmt_execute($stmtItems);
$resItems = mysqli_stmt_get_result($stmtItems);
while($row = mysqli_fetch_assoc($resItems)) $items[] = $row;

if (!$data) die("Data tidak ditemukan");
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Cetak Resi - <?= $data['nomor_resi'] ?></title>
    <style>
        body { font-family: Arial, sans-serif; font-size: 14px; color: #000; }
        .container { width: 100%; max-width: 800px; margin: 0 auto; border: 1px solid #000; padding: 20px; }
        
        /* HEADER */
        .header { text-align: center; border-bottom: 2px solid #000; padding-bottom: 10px; margin-bottom: 20px; }
        .header h1 { margin: 0; font-size: 24px; text-transform: uppercase; letter-spacing: 2px; }
        .header p { margin: 5px 0 0; font-size: 12px; }
        
        /* INFO PENGIRIMAN */
        .info-grid { display: flex; justify-content: space-between; margin-bottom: 20px; }
        .info-box { width: 48%; border: 1px solid #ccc; padding: 10px; }
        .info-title { font-weight: bold; border-bottom: 1px solid #ccc; padding-bottom: 5px; margin-bottom: 5px; font-size: 12px; color: #555; }
        
        /* TABEL BARANG */
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        th, td { border: 1px solid #000; padding: 8px; text-align: left; }
        th { background-color: #f0f0f0; }
        
        /* FOOTER & BARCODE */
        .footer { display: flex; justify-content: space-between; margin-top: 40px; }
        .signature { text-align: center; width: 30%; }
        .signature-line { margin-top: 60px; border-top: 1px solid #000; }
        
        .resi-box { text-align: right; }
        .resi-number { font-size: 20px; font-weight: bold; font-family: 'Courier New', monospace; border: 2px dashed #000; padding: 5px 15px; display: inline-block; }

        /* BUTTON PRINT (Hilang saat diprint) */
        .no-print { text-align: center; margin-bottom: 20px; }
        .btn-print { background: #007bff; color: white; border: none; padding: 10px 20px; cursor: pointer; border-radius: 5px; }
        
        @media print {
            .no-print { display: none; }
            .container { border: none; }
        }
    </style>
</head>
<body>

    <div class="no-print">
        <button onclick="window.print()" class="btn-print">🖨️ CETAK NOTA / RESI</button>
        <button onclick="window.close()" style="margin-left:10px; padding:10px;">Tutup</button>
    </div>

    <div class="container">
        <div class="header">
            <h1>K4 LOGISTICS INDONESIA</h1>
            <p>Jalan Logistik No. 4, Cirebon, Jawa Barat | Telp: (021) 555-0199</p>
            <p>www.k4logistics.com | support@k4logistics.com</p>
        </div>

        <div style="text-align: right; margin-bottom: 20px;">
            <small>Nomor Resi:</small><br>
            <span class="resi-number"><?= $data['nomor_resi'] ?></span>
        </div>

        <div class="info-grid">
            <div class="info-box">
                <div class="info-title">DARI (PENGIRIM)</div>
                <strong><?= strtoupper($data['nama_pengirim']) ?></strong><br>
                </div>
            <div class="info-box">
                <div class="info-title">KEPADA (PENERIMA)</div>
                <strong><?= strtoupper($data['nama_penerima']) ?></strong><br>
                <?= $data['no_telepon'] ?><br>
                <div style="margin-top:5px; font-size:12px;">
                    <?= nl2br($data['alamat_tujuan']) ?>
                </div>
            </div>
        </div>

        <table>
            <thead>
                <tr>
                    <th style="width: 5%;">No</th>
                    <th>Deskripsi Barang</th>
                    <th style="width: 15%;">Berat (Kg)</th>
                    <th style="width: 25%;">Ongkos Kirim (Rp)</th>
                </tr>
            </thead>
            <tbody>
                <?php 
                $no = 1; 
                $totalBerat = 0; 
                $totalOngkir = 0;
                ?>
                <?php foreach($items as $item): ?>
                <tr>
                    <td style="text-align: center;"><?= $no++ ?></td>
                    <td><?= $item['nama_barang'] ?></td>
                    <td><?= $item['berat_kg'] ?></td>
                    <td style="text-align: right;"><?= number_format($item['ongkir'], 0, ',', '.') ?></td>
                </tr>
                <?php 
                    $totalBerat += $item['berat_kg'];
                    $totalOngkir += $item['ongkir'];
                ?>
                <?php endforeach; ?>
            </tbody>
            <tfoot>
                <tr>
                    <th colspan="2" style="text-align: right;">TOTAL</th>
                    <th><?= $totalBerat ?> Kg</th>
                    <th style="text-align: right;">Rp <?= number_format($totalOngkir, 0, ',', '.') ?></th>
                </tr>
            </tfoot>
        </table>

        <div style="margin-bottom: 20px; font-size: 12px; color: #555;">
            * Tanggal Input: <?= date('d F Y H:i', strtotime($data['tanggal_pengajuan'])) ?><br>
            * Status Saat Ini: <strong><?= strtoupper($data['status']) ?></strong>
        </div>

        <div class="footer">
            <div class="signature">
                <p>Admin / Petugas</p>
                <div class="signature-line"></div>
                ( ................................... )
            </div>
            <div class="signature">
                <p>Penerima Barang</p>
                <div class="signature-line"></div>
                ( <?= $data['nama_penerima'] ?> )
            </div>
        </div>

    </div>

</body>
</html>