<?php
require "../../config/config.default.php";
function insert($conn, $table, $data = null)
{
  $command = 'INSERT INTO ' . $table;
  $field = $value = null;
  foreach ($data as $f => $v) {
    $field  .= ',' . $f;
    $value  .= ", '" . $v . "'";
  }
  $command .= ' (' . substr($field, 1) . ')';
  $command .= ' VALUES(' . substr($value, 1) . ')';
  $exec = $conn->query($command) or die($conn->error);
  ($exec) ? $status = 1 : $status = 0;
  return $status;
}
function deleteFolder($folderPath) {
  if (!is_dir($folderPath)) {
      return false;
  }

  $files = array_diff(scandir($folderPath), array('.', '..'));

  foreach ($files as $file) {
      $filePath = $folderPath . DIRECTORY_SEPARATOR . $file;
      if (is_dir($filePath)) {
          deleteFolder($filePath);
      } else {
          unlink($filePath);
      }
  }

  return rmdir($folderPath);
}
// var_dump($koneksi);die();
$id_pengawas = isset($_SESSION['id_pengawas']) ? $_SESSION['id_pengawas'] : 0;
if ($id_pengawas == 0) {
    header('location:login.php');
    exit();
}

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $idSoal = $_POST['id_mapel'];
    $target_dir = "../upload_data/";
    
    $zip_file = $target_dir . basename($_FILES["word_file"]["name"]);
    $fileType = pathinfo($zip_file, PATHINFO_EXTENSION);

    // Pastikan file adalah ZIP
    if ($fileType != "zip") {
        die("Format file tidak didukung! Harus .zip");
    }

    // Pindahkan file ZIP ke folder upload
    if (!move_uploaded_file($_FILES["word_file"]["tmp_name"], $zip_file)) {
        die("Gagal mengunggah file.");
    }

    // Ekstrak ZIP ke folder sementara
    $extract_path = "../upload_data/temp_import/";
    if (!is_dir($extract_path)) {
        mkdir($extract_path, 0777, true);
    }

    $zip = new ZipArchive();
    if ($zip->open($zip_file) === TRUE) {
        $zip->extractTo($extract_path);
        $zip->close();
    } else {
        die("Gagal mengekstrak file ZIP.");
    }

    // Cari file JSON dalam folder hasil ekstrak
    $json_file = glob($extract_path . "/*.json")[0] ?? "";
    if (!$json_file || !file_exists($json_file)) {
        die("File JSON tidak ditemukan dalam ZIP.");
    }

    // Baca isi JSON
    $json_content = file_get_contents($json_file);
    $json_data = json_decode($json_content, true);
    
    if (!$json_data) {
        die("Gagal membaca JSON.");
    }
   
    // Ambil soal dan gambar dari JSON
    $soal_data = $json_data['data'] ?? [];
    $gambar_data = $json_data['gambar'] ?? [];
    //print_r($soal_data);die();
    // **Simpan soal ke database (Loop Sendiri)**
    foreach ($soal_data as $soal) {
        insert($koneksi,'soal', [
            'id_mapel' => $idSoal,
            'nomor' => $soal['nomor'],
            'soal' => $soal['soal'],
            'jenis' => $soal['jenis'],
            // 'pilihan' => json_encode([
            //     'A' => $soal['pilA'],
            //     'B' => $soal['pilB'],
            //     'C' => $soal['pilC'],
            //     'D' => $soal['pilD'],
            //     'E' => $soal['pilE']
            // ]),
            'pilA' => $soal['pilA'],
            'pilB' => $soal['pilB'],
            'pilC' => $soal['pilC'],
            'pilD' => $soal['pilD'],
            'pilE' => $soal['pilE'],
            'jawaban' => $soal['jawaban'],
            'file' => $soal['file'],
            'file1' => $soal['file1'],
            'fileA' => $soal['fileA'],
            'fileB' => $soal['fileB'],
            'fileC' => $soal['fileC'],
            'fileD' => $soal['fileD'],
            'fileE' => $soal['fileE'],
            'opsiMulti' => $soal['opsiMulti'],
            'point' => $soal['point']
        ]);
        
    }
    
    // **Simpan data gambar ke database (Loop Sendiri)**
    foreach ($gambar_data as $gambar) {
        insert($koneksi,'file_pendukung', [
            'id_mapel' => $gambar['id_mapel'],
            'nama_file' => $gambar['nama_file'],
            'status_file' => 1
        ]);
    }

    // **Pindahkan semua gambar dari folder ZIP ke ../files/**
    $gambar_folder = $extract_path . "gambar/";
    if (is_dir($gambar_folder)) {
        $gambar_files = scandir($gambar_folder);
        foreach ($gambar_files as $gambar) {
            if ($gambar != "." && $gambar != "..") {
                $source_path = $gambar_folder . $gambar;
                $dest_path = "../../files/" . $gambar;

                if (file_exists($source_path)) {
                    copy($source_path, $dest_path);
                }
            }
        }
    }

    // **Hapus file sementara**
    unlink($zip_file);
    array_map('unlink', glob("$extract_path/*"));
    rmdir($extract_path);
    deleteFolder($extract_path);
    header('location:'.$homeurl.'/'.$crew.'/?pg=banksoal&tambah=yes&ac=lihat&id='.$idSoal);
}
?>
