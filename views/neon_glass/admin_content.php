<div class="row g-4">
    <div class="col-12">
        <div class="card border-0 p-4 position-relative overflow-hidden">
            <div class="card-body position-relative z-1">
                <h2 class="fw-bold" style="color: var(--neon-blue);">Halo, <?= ucfirst($_SESSION['username'] ?? 'Admin') ?>! 👋</h2>
                <p class="text-muted lead">Selamat datang di Sistem Manajemen Logistik v2.0 (Neon Edition).</p>
                <div class="d-flex gap-2 mt-3">
                    <a href="../pengiriman/add.php" class="btn btn-primary">
                        <i class="bi bi-plus-lg"></i> Buat Pengiriman Baru
                    </a>
                    <a href="../pengiriman/index.php" class="btn btn-outline-light">
                        Lihat Data
                    </a>
                </div>
            </div>
            <div style="position: absolute; right: -20px; bottom: -20px; opacity: 0.1;">
                <i class="bi bi-truck display-1 text-white"></i>
            </div>
        </div>
    </div>
</div>