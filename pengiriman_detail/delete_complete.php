<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';
require_once '../config/database.php';

requireAuth();
requireModuleAccess('pengiriman_detail');

// Ambil ID Pengiriman (Parent) dari URL
$id_pengiriman = (int) ($_GET['id_pengiriman'] ?? 0);

if (!$id_pengiriman) {
    // Jika tidak ada ID, kembalikan ke index
    redirect('index.php');
}

// 1. HAPUS FILE FOTO FISIK DARI FOLDER
// Kita harus ambil dulu nama-nama foto barang yang terkait dengan pengiriman ini
$queryGetFiles = "SELECT foto_barang FROM pengiriman_detail WHERE id_pengiriman = ?";
$stmt = mysqli_prepare($connection, $queryGetFiles);
mysqli_stmt_bind_param($stmt, "i", $id_pengiriman);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);

while ($row = mysqli_fetch_assoc($result)) {
    if (!empty($row['foto_barang'])) {
        $filePath = '../uploads/' . $row['foto_barang'];
        // Cek apakah file ada di folder, jika ada hapus
        if (file_exists($filePath)) {
            unlink($filePath);
        }
    }
}
mysqli_stmt_close($stmt);

// 2. HAPUS DATA BARANG (CHILD) DARI DATABASE
// Menghapus semua barang yang punya id_pengiriman tersebut
$queryDeleteItems = "DELETE FROM pengiriman_detail WHERE id_pengiriman = ?";
$stmtItems = mysqli_prepare($connection, $queryDeleteItems);
mysqli_stmt_bind_param($stmtItems, "i", $id_pengiriman);
$hapus_barang = mysqli_stmt_execute($stmtItems);
mysqli_stmt_close($stmtItems);

// 3. HAPUS DATA PENGIRIMAN (PARENT/RESI) DARI DATABASE
// Menghapus data resi utamanya
$queryDeleteParent = "DELETE FROM pengiriman WHERE id_pengiriman = ?";
$stmtParent = mysqli_prepare($connection, $queryDeleteParent);
mysqli_stmt_bind_param($stmtParent, "i", $id_pengiriman);
$hapus_resi = mysqli_stmt_execute($stmtParent);
mysqli_stmt_close($stmtParent);

// 4. CEK HASIL & REDIRECT
if ($hapus_barang && $hapus_resi) {
    echo "<script>
            alert('BERHASIL: Paket pengiriman dan seluruh barang didalamnya telah dihapus permanen.');
            window.location.href = 'index.php';
          </script>";
} else {
    echo "<script>
            alert('GAGAL: Terjadi kesalahan saat menghapus data.');
            window.location.href = 'index.php';
          </script>";
}
?>