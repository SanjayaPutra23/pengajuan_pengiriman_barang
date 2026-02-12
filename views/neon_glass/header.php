<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>K4 Logistics - Neon System</title>
    <link rel="icon" type="image/png" href="../img/bird.png">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        :root {
            /* Palette Warna Neon */
            --bg-dark: #090a0f;
            --neon-blue: #00f3ff;
            --neon-purple: #bc13fe;
            --neon-green: #00ff9d;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --glass-border: 1px solid rgba(255, 255, 255, 0.08);
            --text-main: #ffffff;
            --text-muted: rgba(255, 255, 255, 0.6);
        }

        body {
            font-family: 'Outfit', sans-serif;
            background: var(--bg-dark);
            color: var(--text-main);
            overflow-x: hidden;
        }

        /* Layout Wrapper */
        .wrapper {
            display: flex;
            width: 100%;
            min-height: 100vh;
        }

        /* --- GLASS COMPONENTS --- */
        .card, .dropdown-menu {
            background: var(--glass-bg);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: var(--glass-border);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.3);
            color: white;
        }
        
        .card-header {
            background: rgba(255, 255, 255, 0.02);
            border-bottom: var(--glass-border);
            color: var(--neon-blue);
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* --- FORMS --- */
        .form-control, .form-select {
            background: rgba(0, 0, 0, 0.4);
            border: var(--glass-border);
            color: white;
        }
        .form-control:focus, .form-select:focus {
            background: rgba(0, 0, 0, 0.6);
            border-color: var(--neon-blue);
            box-shadow: 0 0 10px rgba(0, 243, 255, 0.2);
            color: white;
        }
        ::placeholder { color: rgba(255, 255, 255, 0.3); }

        /* --- TABLES --- */
        .table {
            --bs-table-bg: transparent;
            --bs-table-color: var(--text-main);
            --bs-table-border-color: rgba(255,255,255,0.1);
        }
        .table thead th {
            color: var(--neon-blue);
            background: rgba(255,255,255,0.05);
            font-weight: 600;
        }
        .table-hover tbody tr:hover {
            background-color: rgba(0, 243, 255, 0.05);
        }

        /* --- BUTTONS --- */
        .btn-primary {
            background: transparent;
            border: 1px solid var(--neon-blue);
            color: var(--neon-blue);
        }
        .btn-primary:hover {
            background: var(--neon-blue);
            color: #000;
            box-shadow: 0 0 15px var(--neon-blue);
        }

        /* SCROLLBAR */
        ::-webkit-scrollbar { width: 8px; }
        ::-webkit-scrollbar-track { background: #090a0f; }
        ::-webkit-scrollbar-thumb { background: #333; border-radius: 4px; }
        ::-webkit-scrollbar-thumb:hover { background: var(--neon-blue); }
    </style>
</head>
<body>
    <div class="wrapper">