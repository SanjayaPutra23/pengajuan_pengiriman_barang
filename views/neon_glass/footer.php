</div> <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            const toggleBtn = document.getElementById('sidebarToggle');
            const sidebar = document.getElementById('sidebar');
            const mainContent = document.querySelector('.main'); // Jika ada wrapper main content

            // 1. CEK MEMORI SAAT HALAMAN DIMUAT
            // Apakah user sebelumnya menutup sidebar?
            const savedState = localStorage.getItem('sidebar-state');
            
            // Jika status tersimpan adalah 'closed', langsung tambahkan class 'collapsed'
            if (savedState === 'closed') {
                sidebar.classList.add('collapsed');
                // Nonaktifkan transisi sebentar agar tidak ada animasi 'mengerut' saat pindah halaman
                sidebar.style.transition = 'none';
                setTimeout(() => {
                    sidebar.style.transition = ''; // Kembalikan animasi setelah halaman siap
                }, 300);
            }

            // 2. LOGIKA KLIK TOMBOL
            if(toggleBtn){
                toggleBtn.addEventListener('click', function(e) {
                    e.preventDefault(); // Mencegah reload jika tombolnya berupa link
                    
                    // Toggle class
                    sidebar.classList.toggle('collapsed');
                    
                    // 3. SIMPAN STATUS BARU KE MEMORI
                    if (sidebar.classList.contains('collapsed')) {
                        localStorage.setItem('sidebar-state', 'closed');
                    } else {
                        localStorage.setItem('sidebar-state', 'open');
                    }
                });
            }
        });
    </script>
</body>
</html>