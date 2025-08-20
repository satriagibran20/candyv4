<?php
include 'config/setting_database.php';
?>
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Akses Ditolak</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-slate-100 flex items-center justify-center p-4">
  <div class="bg-white p-8 md:p-10 rounded-2xl shadow-xl max-w-md w-full text-center transition-all">
    <div class="mx-auto flex h-16 w-16 items-center justify-center rounded-full bg-red-100">
      <svg class="h-10 w-10 text-red-600" xmlns="http://www.w3.org/2000/svg" fill="none"
           viewBox="0 0 24 24" stroke-width="1.5" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round"
              d="M12 9v3.75m0-10.036A11.959 11.959 0 013.598 6 11.99 11.99 0 003 9.75c0 5.592 
              3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.31-.21-2.57-.598-3.75h-.152c-3.196 
              0-6.1-1.249-8.25-3.286zm0 13.036h.008v.008H12v-.008z" />
      </svg>
    </div>

    <h1 class="mt-6 text-3xl font-bold text-slate-900">
      Akses Ditolak
    </h1>
    <p class="mt-3 text-base text-slate-600">
      Halaman ini dilindungi dan hanya dapat diakses melalui aplikasi resmi <span class="font-semibold text-red-600">Exambro</span>.
    </p>

    <!-- Tombol Download -->
    <?php
    if($urlDownloadExambroStatus == 1){
    ?>
    <div class="mt-6">
      <a href="<?= $urlDownloadExambro ?>" target="_blank"
         class="inline-block px-6 py-2 rounded-lg bg-indigo-600 text-white font-semibold hover:bg-indigo-700 transition">
        Unduh Aplikasi Exambro
      </a>
    </div>
    <?php } ?>
  </div>
</body>
</html>
