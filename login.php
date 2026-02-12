<?php
// ==========================================
// BAGIAN PHP (SECURITY & LOGIC)
// ==========================================
ini_set('session.cookie_httponly', 1);
ini_set('session.cookie_secure', 0); 
ini_set('session.cookie_path', '/');
ini_set('session.use_strict_mode', 1);
session_start();

if (isset($_SESSION['user_id']) && empty($_SESSION['role'])) {
    session_destroy();
}

require_once 'lib/functions.php';
require_once 'lib/auth.php';

if (isset($_SESSION['user_id'])) {
    redirectBasedOnRole($_SESSION['role']);
}

$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!validateCSRFToken($_POST['csrf_token'] ?? '')) {
        die('Invalid request. CSRF token mismatch.');
    }
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';
    
    if (empty($username) || empty($password)) {
        $error = "Username dan Password harus diisi.";
    } else {
        $role = login($username, $password);
        if ($role) {
            redirectBasedOnRole($role);
        } else {
            $error = "Username atau Password salah.";
        }
    }
}
$csrfToken = generateCSRFToken();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - K4 Logistics</title>
    <link rel="icon" type="image/png" href="img/bird.png">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        html { height: 100%; }
        
        body {
            height: 100%;
            margin: 0;
            padding: 0;
            background: #090a0f;
            font-family: 'Outfit', sans-serif;
            display: flex;
            align-items: center;     
            justify-content: center; 
            overflow: hidden; 
        }

        /* --- BACKGROUND GLOW --- */
        .glow-circle {
            position: absolute;
            width: 600px;
            height: 600px;
            border-radius: 50%;
            opacity: 0.25;
            filter: blur(80px);
            z-index: -1;
            pointer-events: none;
        }
        .top-left { 
            top: -200px; left: -200px; 
            background: radial-gradient(#bc13fe, transparent 70%); 
        }
        .bottom-right { 
            bottom: -200px; right: -200px; 
            background: radial-gradient(#00f3ff, transparent 70%); 
        }

        /* --- WRAPPER --- */
        .login-wrapper {
            position: relative;
            z-index: 10;
            width: 100%;
            max-width: 400px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* --- LOTTIE --- */
        .lottie-container {
            margin-bottom: -60px;
            position: relative;
            z-index: 20;
            filter: drop-shadow(0 0 15px rgba(0, 255, 157, 0.4));
            pointer-events: none;
        }

        /* --- CARD --- */
        .glass-card {
            background: rgba(255, 255, 255, 0.03);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-top: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 24px;
            padding: 60px 30px 40px 30px;
            width: 100%;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
        }

        /* --- INPUTS --- */
        .form-control {
            background: rgba(0, 0, 0, 0.4) !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            color: white !important;
            border-radius: 12px;
            padding: 12px;
            padding-right: 40px; /* Jarak kanan agar teks tidak menabrak ikon mata */
        }
        .form-control:focus {
            background: rgba(0, 0, 0, 0.6) !important;
            border-color: #00ff9d !important;
            box-shadow: 0 0 15px rgba(0, 255, 157, 0.2) !important;
        }
        ::placeholder { color: rgba(255, 255, 255, 0.4) !important; }

        /* --- ICON MATA PASSWORD --- */
        .password-toggle-icon {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(255, 255, 255, 0.5);
            cursor: pointer;
            z-index: 10;
            transition: color 0.3s;
        }
        .password-toggle-icon:hover {
            color: #00ff9d; /* Berubah jadi hijau neon saat dihover */
        }

        /* --- BUTTON --- */
        .btn-neon {
            background: linear-gradient(135deg, #00ff9d 0%, #00c3ff 100%);
            border: none;
            color: #000;
            font-weight: 700;
            padding: 12px;
            width: 100%;
            border-radius: 12px;
            margin-top: 15px;
            transition: all 0.3s;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        .btn-neon:hover {
            box-shadow: 0 0 30px rgba(0, 255, 157, 0.6);
            transform: translateY(-2px);
            color: #000;
        }

        .text-neon { color: #00ff9d; }
        .text-muted { color: rgba(255, 255, 255, 0.5) !important; }
        
        .alert-danger {
            background: rgba(255, 0, 55, 0.15);
            border: 1px solid rgba(255, 0, 55, 0.3);
            color: #ff8fa3;
        }
    </style>
</head>
<body>

    <div class="glow-circle top-left"></div>
    <div class="glow-circle bottom-right"></div>

    <div class="login-wrapper">
        
        <div class="lottie-container">
            <lottie-player 
                src="img/Delivery.json" 
                background="transparent" 
                speed="1" 
                style="width: 250px; height: 250px;" 
                loop 
                autoplay>
            </lottie-player>
        </div>

        <div class="glass-card text-center">
            <h3 class="mb-1 text-white fw-bold">WELCOME BACK</h3>
            <p class="text-muted mb-4 small">Pengajuan Pengiriman Barang</p>
            
            <?php if (!empty($error)): ?>
                <div class="alert alert-danger py-2 small rounded-3 mb-3">
                    <?= htmlspecialchars($error) ?>
                </div>
            <?php endif; ?>

            <form method="POST">
                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($csrfToken, ENT_QUOTES) ?>">
                
                <div class="mb-3 text-start">
                    <label class="form-label text-neon small fw-bold">USERNAME</label>
                    <input type="username" name="username" id="usernameInput" class="form-control" placeholder="Masukan username" required>
                </div>
                
                <div class="mb-4 text-start">
                    <label class="form-label text-neon small fw-bold">PASSWORD</label>
                    <div class="position-relative">
                        <input type="password" name="password" id="passwordInput" class="form-control" placeholder="Masukkan Password" required>
                        <i class="bi bi-eye-slash password-toggle-icon" id="togglePassword"></i>
                    </div>
                </div>
                
                <button type="submit" class="btn btn-neon">LOGIN SEKARANG</button>
            </form>
            <div class="text-center border-top border-secondary pt-3">
                <p class="text-muted small mb-2">Ingin melacak paket?</p>
                <a href="track.php" class="btn btn-outline-info w-100 py-2">
                    <i class="bi bi-search me-2"></i> TRACK BARANG DENGAN NO RESI
                </a>
            </div>
        </div>
    </div>

    <script src="https://unpkg.com/@lottiefiles/lottie-player@latest/dist/lottie-player.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <script>
        const togglePassword = document.querySelector('#togglePassword');
        const password = document.querySelector('#passwordInput');

        togglePassword.addEventListener('click', function (e) {
            // 1. Toggle tipe attribute (password <-> text)
            const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
            password.setAttribute('type', type);
            
            // 2. Toggle Icon Mata (Garis miring <-> Terbuka)
            this.classList.toggle('bi-eye');
            this.classList.toggle('bi-eye-slash');
        });
    </script>

</body>
</html>