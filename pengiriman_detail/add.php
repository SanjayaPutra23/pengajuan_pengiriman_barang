<?php
session_start();
require_once '../lib/functions.php';
require_once '../lib/auth.php';

requireAuth();
requireModuleAccess('pengiriman_detail');

require_once '../config/database.php';

// Ambil ID dari URL (untuk auto select)
$id_pengiriman_auto = $_GET['id_pengiriman'] ?? '';

// AMBIL DAFTAR PENGIRIMAN
$queryList = "SELECT id_pengiriman, nomor_resi, nama_penerima FROM pengiriman ORDER BY id_pengiriman DESC";
$resultList = mysqli_query($connection, $queryList);

$error = $success = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $id_pengiriman_post = trim($_POST['id_pengiriman'] ?? '');
    
    // Ambil data array dari form
    $nama_barangs = $_POST['nama_barang'] ?? [];
    $berat_kgs    = $_POST['berat_kg'] ?? [];
    $ongkirs      = $_POST['ongkir'] ?? []; // Inputan Baru
    $fotos        = $_FILES['foto_barang'] ?? [];

    if (empty($id_pengiriman_post)) {
        $error = "Pilih Data Pengiriman/Resi terlebih dahulu.";
    } elseif (empty($nama_barangs) || empty($nama_barangs[0])) {
        $error = "Minimal isi satu barang.";
    }

    if (!$error) {
        $jumlah_sukses = 0;
        $stmt = mysqli_prepare($connection, "INSERT INTO `pengiriman_detail` (id_pengiriman, nama_barang, berat_kg, ongkir, foto_barang) VALUES (?, ?, ?, ?, ?)");

        // LOOPING SETIAP BARIS INPUT
        for ($i = 0; $i < count($nama_barangs); $i++) {
            $nama   = trim($nama_barangs[$i]);
            $berat  = floatval($berat_kgs[$i]);
            $ongkir = floatval($ongkirs[$i]); // Ambil ongkir
            
            // Skip jika nama barang kosong (baris tidak terpakai)
            if (empty($nama)) continue;

            // HANDLE UPLOAD FOTO PER ITEM
            $foto_name = '';
            if (!empty($fotos['name'][$i])) {
                $uploadDir = '../uploads/';
                if (!is_dir($uploadDir)) mkdir($uploadDir, 0777, true);

                $fileName = $fotos['name'][$i];
                $tmpName  = $fotos['tmp_name'][$i];
                $ext      = pathinfo($fileName, PATHINFO_EXTENSION);
                
                // Nama unik per item
                $newFileName = "barang_" . $id_pengiriman_post . "_" . uniqid() . "_item$i." . $ext;
                
                if (move_uploaded_file($tmpName, $uploadDir . $newFileName)) {
                    $foto_name = $newFileName;
                }
            }

            // Bind Param: id(i), nama(s), berat(d), ongkir(d), foto(s)
            mysqli_stmt_bind_param($stmt, "isdds", $id_pengiriman_post, $nama, $berat, $ongkir, $foto_name);
            
            if (mysqli_stmt_execute($stmt)) {
                $jumlah_sukses++;
            }
        }
        mysqli_stmt_close($stmt);

        if ($jumlah_sukses > 0) {
            $success = "$jumlah_sukses barang berhasil ditambahkan sekaligus.";
            echo "<script>
                setTimeout(function() {
                    window.location.href = 'index.php';
                }, 2000);
            </script>";
        } else {
            $error = "Gagal menyimpan data. Pastikan input valid.";
        }
    }
}
?>

<?php include '../views/'.$THEME.'/header.php'; ?>
<?php include '../views/'.$THEME.'/sidebar.php'; ?>
<?php include '../views/'.$THEME.'/topnav.php'; ?>
<?php include '../views/'.$THEME.'/upper_block.php'; ?>

<style>
    /* Style Khusus Table Input */
    .table-input th { background: rgba(0, 243, 255, 0.1); color: #00f3ff; border: none; }
    .table-input td { border-bottom: 1px solid rgba(255,255,255,0.1); vertical-align: middle; }
    .btn-remove { cursor: pointer; color: #ff4b4b; transition: 0.3s; }
    .btn-remove:hover { color: #ff0000; transform: scale(1.2); }
    .summary-box { background: rgba(0,0,0,0.3); border: 1px solid rgba(0,243,255,0.3); border-radius: 10px; padding: 15px; }
</style>

<div class="card">
    <div class="card-header d-flex align-items-center justify-content-between">
        <div>
            <i class="bi bi-cart-plus me-2"></i>
            <h5 class="d-inline mb-0">INPUT MASSAL (BULK INSERT)</h5>
        </div>
        <small class="text-muted fst-italic">Mendukung input banyak barang sekaligus</small>
    </div>
    
    <div class="card-body">
        
        <?php if ($error): ?> <?= showAlert($error, 'danger') ?> <?php endif; ?>
        <?php if ($success): ?> <?= showAlert($success, 'success') ?> <?php endif; ?>

        <form method="POST" enctype="multipart/form-data" id="bulkForm">
            
            <div class="mb-4 p-3 rounded" style="background: rgba(255,255,255,0.05);">
                <label class="form-label text-info fw-bold">1. Pilih Resi Pengiriman <span class="text-danger">*</span></label>
                <select name="id_pengiriman" class="form-select" required>
                    <option value="">-- Pilih Data Pengiriman --</option>
                    <?php while($row = mysqli_fetch_assoc($resultList)): ?>
                        <?php $selected = ($id_pengiriman_auto == $row['id_pengiriman']) ? 'selected' : ''; ?>
                        <option value="<?= $row['id_pengiriman'] ?>" <?= $selected ?>>
                            [<?= $row['nomor_resi'] ?>] - <?= htmlspecialchars($row['nama_penerima']) ?>
                        </option>
                    <?php endwhile; ?>
                </select>
            </div>

            <label class="form-label text-info fw-bold mb-2">2. Daftar Barang</label>
            <div class="table-responsive">
                <table class="table table-borderless table-input" id="itemTable">
                    <thead>
                        <tr class="text-center">
                            <th style="width: 5%;">No</th>
                            <th style="width: 30%;">Nama Barang</th>
                            <th style="width: 15%;">Berat (Kg)</th>
                            <th style="width: 20%;">Ongkir (Rp)</th>
                            <th style="width: 25%;">Foto</th>
                            <th style="width: 5%;"></th>
                        </tr>
                    </thead>
                    <tbody id="tableBody">
                        <tr class="item-row">
                            <td class="text-center text-muted row-number">1</td>
                            <td><input type="text" name="nama_barang[]" class="form-control form-control-sm" placeholder="Nama Barang" required></td>
                            <td><input type="number" step="0.1" name="berat_kg[]" class="form-control form-control-sm input-berat" placeholder="0.0" oninput="calculateTotal()"></td>
                            <td><input type="number" name="ongkir[]" class="form-control form-control-sm input-ongkir" placeholder="Rp 0" oninput="calculateTotal()"></td>
                            <td><input type="file" name="foto_barang[]" class="form-control form-control-sm" accept="image/*"></td>
                            <td class="text-center"><i class="bi bi-x-circle btn-remove" onclick="removeRow(this)"></i></td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <button type="button" class="btn btn-outline-info btn-sm mb-4" onclick="addRow()">
                <i class="bi bi-plus-lg"></i> Tambah Baris Baru
            </button>

            <div class="row justify-content-end">
                <div class="col-md-5">
                    <div class="summary-box">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Total Item:</span>
                            <span class="text-white fw-bold" id="sumItem">1</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted">Total Berat:</span>
                            <span class="text-info fw-bold"><span id="sumBerat">0</span> Kg</span>
                        </div>
                        <div class="d-flex justify-content-between border-top border-secondary pt-2">
                            <span class="text-white">TOTAL ONGKIR:</span>
                            <span class="text-warning fw-bold fs-5">Rp <span id="sumOngkir">0</span></span>
                        </div>
                    </div>
                </div>
            </div>

            <div class="d-flex gap-2 mt-4 border-top border-secondary pt-3">
                <button type="submit" class="btn btn-primary px-4 py-2 w-100">
                    <i class="bi bi-save me-2"></i> SIMPAN SEMUA BARANG
                </button>
                <a href="index.php" class="btn btn-outline-light px-4 py-2">Batal</a>
            </div>
        </form>
    </div>
</div>

<script>
    // Fungsi Menambah Baris Baru
    function addRow() {
        const tableBody = document.getElementById('tableBody');
        const rowCount = tableBody.rows.length + 1;
        
        // Template baris baru
        const newRow = `
            <tr class="item-row">
                <td class="text-center text-muted row-number">${rowCount}</td>
                <td><input type="text" name="nama_barang[]" class="form-control form-control-sm" placeholder="Nama Barang" required></td>
                <td><input type="number" step="0.1" name="berat_kg[]" class="form-control form-control-sm input-berat" placeholder="0.0" oninput="calculateTotal()"></td>
                <td><input type="number" name="ongkir[]" class="form-control form-control-sm input-ongkir" placeholder="Rp 0" oninput="calculateTotal()"></td>
                <td><input type="file" name="foto_barang[]" class="form-control form-control-sm" accept="image/*"></td>
                <td class="text-center"><i class="bi bi-x-circle btn-remove" onclick="removeRow(this)"></i></td>
            </tr>
        `;
        
        // Insert HTML di akhir tbody
        tableBody.insertAdjacentHTML('beforeend', newRow);
        calculateTotal();
    }

    // Fungsi Menghapus Baris
    function removeRow(btn) {
        const tableBody = document.getElementById('tableBody');
        if (tableBody.rows.length > 1) {
            btn.closest('tr').remove();
            updateRowNumbers();
            calculateTotal();
        } else {
            alert("Minimal harus ada satu baris!");
        }
    }

    // Update Nomor Urut
    function updateRowNumbers() {
        const rows = document.querySelectorAll('.item-row');
        rows.forEach((row, index) => {
            row.querySelector('.row-number').innerText = index + 1;
        });
    }

    // Fungsi Kalkulasi Live (Total Berat & Ongkir)
    function calculateTotal() {
        let totalBerat = 0;
        let totalOngkir = 0;
        let totalItem = 0;

        const beratInputs = document.querySelectorAll('.input-berat');
        const ongkirInputs = document.querySelectorAll('.input-ongkir');

        beratInputs.forEach(input => {
            const val = parseFloat(input.value) || 0;
            totalBerat += val;
            totalItem++; // Hitung jumlah baris
        });

        ongkirInputs.forEach(input => {
            const val = parseFloat(input.value) || 0;
            totalOngkir += val;
        });

        // Update tampilan
        document.getElementById('sumItem').innerText = totalItem;
        document.getElementById('sumBerat').innerText = totalBerat.toFixed(2); // 2 desimal
        document.getElementById('sumOngkir').innerText = totalOngkir.toLocaleString('id-ID'); // Format Rupiah
    }
</script>

<?php include '../views/'.$THEME.'/lower_block.php'; ?>
<?php include '../views/'.$THEME.'/footer.php'; ?>