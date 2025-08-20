<?php

include("core/c_admin.php");
(isset($_SESSION['id_pengawas'])) ? $id_pengawas = $_SESSION['id_pengawas'] : $id_pengawas = 0;
($id_pengawas == 0) ? header('location:index.php') : null;

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['file_name'])) {
  $backupDir = "word_soal_backup/";
  $file = basename($_POST['file_name']); // Mencegah path traversal
  $filePath = realpath($backupDir . $file); // Mendapatkan path absolut file

  // Periksa apakah file berada dalam direktori yang diizinkan
  if ($filePath === false || strpos($filePath, realpath($backupDir)) !== 0) {
    echo "<script>alert('Akses tidak diizinkan!'); window.history.back();</script>";
    exit;
  }

  // Periksa apakah file ada dan bisa dibaca
  if (file_exists($filePath) && is_readable($filePath)) {
    header('Content-Description: File Transfer');
    header('Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document');
    header('Content-Disposition: attachment; filename="' . $file . '"');
    header('Expires: 0');
    header('Cache-Control: must-revalidate');
    header('Pragma: public');
    header('Content-Length: ' . filesize($filePath));
    readfile($filePath);
    exit;
  } else {
    echo "<script>alert('File tidak ditemukan atau tidak dapat diakses.'); window.history.back();</script>";
    exit;
  }
}
