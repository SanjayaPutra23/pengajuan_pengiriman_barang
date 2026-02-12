<?php 
// Logika Menu Aktif
$current_dir = basename(dirname($_SERVER['PHP_SELF']));
?>
<style>
    .sidebar {
        width: 260px; /* Lebar Normal */
        min-height: 100vh;
        background: rgba(0,0,0,0.2);
        border-right: 1px solid rgba(255,255,255,0.05);
        display: flex;
        flex-direction: column;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1); /* Animasi halus */
        z-index: 1000;
        flex-shrink: 0; /* Agar tidak tergencet */
        overflow-x: hidden; /* Cegah teks tumpah saat mengecil */
    }

    /* --- MODE COLLAPSED (MENGECIL) --- */
    .sidebar.collapsed {
        width: 80px; /* Kecilkan lebar, JANGAN margin minus */
    }

    /* Sembunyikan semua TEKS (Span & Label) saat collapsed */
    .sidebar.collapsed .menu-label,
    .sidebar.collapsed .sidebar-logo span,
    .sidebar.collapsed .sidebar-link span {
        display: none !important;
        opacity: 0;
        transition: opacity 0.2s;
    }

    /* Atur posisi LOGO saat collapsed */
    .sidebar.collapsed .sidebar-logo {
        justify-content: center; /* Tengahkan Ikon Logo */
        padding: 20px 0;
    }
    
    /* Atur posisi LINK saat collapsed */
    .sidebar.collapsed .sidebar-link {
        justify-content: center; /* Tengahkan Ikon Menu */
        padding: 15px 0;
    }
    
    /* Atur Ikon Link saat collapsed */
    .sidebar.collapsed .sidebar-link i {
        margin-right: 0; /* Hapus jarak kanan */
        font-size: 1.5rem; /* Perbesar ikon sedikit */
    }

    /* --- STYLE NORMAL --- */
    .sidebar-logo {
        padding: 20px 25px;
        font-size: 1.2rem;
        font-weight: 700;
        color: white;
        border-bottom: 1px solid rgba(255,255,255,0.05);
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 12px;
        white-space: nowrap; /* Teks jangan turun baris */
    }
    
    .sidebar-menu { padding: 20px 0; }
    
    .menu-label {
        font-size: 0.7rem;
        text-transform: uppercase;
        color: var(--text-muted);
        padding: 0 25px;
        margin-bottom: 10px;
        margin-top: 20px;
        letter-spacing: 1.5px;
        font-weight: 600;
        white-space: nowrap;
    }
    
    .sidebar-link {
        display: flex;
        align-items: center;
        padding: 12px 25px;
        color: var(--text-muted);
        text-decoration: none;
        transition: 0.3s;
        border-left: 3px solid transparent;
        white-space: nowrap;
    }
    
    .sidebar-link i { 
        margin-right: 12px; 
        font-size: 1.1rem; 
        transition: 0.3s;
    }
    
    .sidebar-link:hover, .sidebar-link.active {
        background: rgba(0, 243, 255, 0.05);
        color: var(--neon-blue);
        border-left-color: var(--neon-blue);
    }
    
    /* Efek Glow pada ikon saat aktif */
    .sidebar-link.active i {
        text-shadow: 0 0 10px var(--neon-blue);
    }
</style>

<aside class="sidebar" id="sidebar">
    <a href="../admin/index.php" class="sidebar-logo">
        <i class="bi bi-box-seam-fill text-info fs-4"></i>
        <span>NEON LOGISTIC</span>
    </a>

    <div class="sidebar-menu">
        
        <div class="menu-label">Main</div>
        
        <a href="../admin/index.php" class="sidebar-link <?= ($current_dir == 'admin') ? 'active' : '' ?>" title="Dashboard">
            <i class="bi bi-speedometer2"></i> 
            <span>Dashboard</span>
        </a>

        <div class="menu-label">Operasional</div>
        
        <a href="../pengiriman/index.php" class="sidebar-link <?= ($current_dir == 'pengiriman') ? 'active' : '' ?>" title="Pengiriman">
            <i class="bi bi-truck"></i> 
            <span>Pengiriman</span>
        </a>
        
        <a href="../pengiriman_detail/index.php" class="sidebar-link <?= ($current_dir == 'pengiriman_detail') ? 'active' : '' ?>" title="Detail Barang">
            <i class="bi bi-boxes"></i> 
            <span>Detail Barang</span>
        </a>

        <div class="menu-label">System</div>
        
        <a href="../logout.php" class="sidebar-link text-danger" title="Logout">
            <i class="bi bi-box-arrow-left"></i> 
            <span>Logout</span>
        </a>
    </div>
</aside>