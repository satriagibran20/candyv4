<?php

include("core/c_admin.php");

// Matikan output buffering jika aktif
if (ob_get_level()) {
    ob_end_clean();
}

// Check if the user is logged in
$id_pengawas = isset($_SESSION['id_pengawas']) ? $_SESSION['id_pengawas'] : 0;
if ($id_pengawas == 0) {
    header('location:login.php');
    exit();
}

$id_mapel = isset($_GET['m']) ? $_GET['m'] : 0;
$mapel = $db->fetch('mapel', ['id_mapel' => $id_mapel]);

// Create filenames and paths
$base_path = "backup_soal/"; // Folder utama penyimpanan
$filename = "SOAL_" . str_replace([" ", ":"], ["-", ""], $mapel['nama']);
$json_filename = $base_path . "$filename.json";
$zip_filename = $base_path . "$filename.zip";
$image_folder = $base_path . "gambar/"; // Folder gambar dalam backup_soal/

// Pastikan folder utama ada
if (!is_dir($base_path)) {
    mkdir($base_path, 0777, true);
}

// Pastikan folder gambar ada
if (!is_dir($image_folder)) {
    mkdir($image_folder, 0777, true);
}

// Fetch soal data
$sqlSoal = "SELECT * FROM soal WHERE id_mapel={$id_mapel}";
$soalData = $db->getDataRedis($id_mapel, $sqlSoal);

// Fetch file pendukung (gambar)
$sqlFilePendukung = "SELECT * FROM file_pendukung WHERE id_mapel={$id_mapel}";
$filePendukungData = $db->getDataRedis('filependukung_' . $id_mapel, $sqlFilePendukung);

// Prepare JSON data
$json_data = [
    'status' => 200,
    'pesan' => 'berhasil',
    'jumlah' => count($soalData),
    'data' => $soalData,
    'gambar' => $filePendukungData
];

// Simpan JSON ke backup_soal/
file_put_contents($json_filename, json_encode($json_data, JSON_PRETTY_PRINT));

// Salin gambar ke backup_soal/gambar/
foreach ($filePendukungData as $file) {
    if (!empty($file->nama_file)) {
        $image_path = '../files/' . $file->nama_file; // Lokasi asli gambar
        $dest_path = $image_folder . basename($file->nama_file); // Lokasi tujuan di backup_soal/gambar/
        if (file_exists($image_path)) {
            copy($image_path, $dest_path);
        }
    }
}

// Buat ZIP
$zip = new ZipArchive();
if ($zip->open($zip_filename, ZipArchive::CREATE | ZipArchive::OVERWRITE) !== true) {
    die("Gagal membuat ZIP");
}

// Tambahkan JSON ke ZIP
$zip->addFile($json_filename, basename($json_filename));

// Tambahkan semua gambar dari backup_soal/gambar/ ke ZIP
$files = scandir($image_folder);
foreach ($files as $file) {
    if ($file != "." && $file != "..") {
        $zip->addFile($image_folder . $file, "gambar/" . $file);
    }
}

// Tutup ZIP setelah selesai
$zip->close();

// Pastikan file ZIP ada sebelum dikirim
if (!file_exists($zip_filename)) {
    die("ZIP tidak ditemukan!");
}

// Bersihkan buffer sebelum mengirim ZIP ke browser
if (ob_get_length()) {
    ob_end_clean();
}

// Set header agar ZIP bisa di-download dengan benar
header('Content-Type: application/zip');
header('Content-Disposition: attachment; filename="' . basename($zip_filename) . '"');
header('Content-Length: ' . filesize($zip_filename));
header("Pragma: no-cache");
header("Expires: 0");

// Kirim file ZIP ke browser
readfile($zip_filename);

// Hapus file sementara setelah dikirim
unlink($json_filename);
array_map('unlink', glob("$image_folder*"));
rmdir($image_folder);
unlink($zip_filename);

exit();
?>
