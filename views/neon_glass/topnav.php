<div class="main w-100 d-flex flex-column" style="min-height: 100vh;">
    
    <nav class="navbar navbar-expand px-4 py-3" style="background: rgba(0,0,0,0.2); border-bottom: 1px solid rgba(255,255,255,0.05);">
        <button class="btn border-0 text-white" id="sidebarToggle">
            <i class="bi bi-list fs-4"></i>
        </button>

        <h5 class="ms-3 mb-0 d-none d-md-block text-white" style="letter-spacing: 1px;">
            <?php 
                if(strpos($_SERVER['REQUEST_URI'], 'admin')) echo 'DASHBOARD';
                elseif(strpos($_SERVER['REQUEST_URI'], 'pengiriman/')) echo 'DATA PENGIRIMAN';
                elseif(strpos($_SERVER['REQUEST_URI'], 'pengiriman_detail/')) echo 'DETAIL BARANG';
                else echo 'PANEL ADMIN';
            ?>
        </h5>

        <div class="navbar-collapse collapse">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item me-3">
                    <a href="#" class="nav-link text-white position-relative">
                        <i class="bi bi-bell"></i>
                        <span class="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-dark rounded-circle">
                            <span class="visually-hidden">New alerts</span>
                        </span>
                    </a>
                </li>
                
                <li class="nav-item dropdown">
                    <a href="#" data-bs-toggle="dropdown" class="nav-link dropdown-toggle text-white d-flex align-items-center">
                        <img src="https://ui-avatars.com/api/?name=<?= $_SESSION['username'] ?? 'Admin' ?>&background=00f3ff&color=000" class="rounded-circle me-2" width="35" height="35">
                        <span class="d-none d-sm-inline"><?= ucfirst($_SESSION['username'] ?? 'User') ?></span>
                    </a>
                    <div class="dropdown-menu dropdown-menu-end">
                        <a href="#" class="dropdown-item">Profile</a>
                        <a href="#" class="dropdown-item">Settings</a>
                        <div class="dropdown-divider border-secondary"></div>
                        <a href="../logout.php" class="dropdown-item text-danger">Logout</a>
                    </div>
                </li>
            </ul>
        </div>
    </nav>