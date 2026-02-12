<nav aria-label="breadcrumb" class="mb-4 glass-card d-inline-block px-3 py-2 rounded-pill">
    <ol class="breadcrumb mb-0">
        <li class="breadcrumb-item"><a href="../admin/index.php" class="text-decoration-none text-info">Home</a></li>
        <?php 
            $path = basename(dirname($_SERVER['PHP_SELF']));
            if($path != 'admin'): 
        ?>
            <li class="breadcrumb-item active text-white" aria-current="page"><?= ucfirst(str_replace('_', ' ', $path)) ?></li>
        <?php endif; ?>
    </ol>
</nav>