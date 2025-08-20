<?php
// (isset($_SESSION['id_pengawas'])) ? $id_pengawas = $_SESSION['id_pengawas'] : $id_pengawas = 0;
// ($id_pengawas == 0) ? header('location:login.php') : null;
// echo "<style> .str{ mso-number-format:\@; } </style>";

require "../../config/config.default.php";
require "../../config/setting_database.php";
include 'word_import_helper.php';
$servername = $hostdb;
$username = $userdb;
$password = $passdb;
$dbname = $namadb;
$idSoal = $_POST['id_bank_soal'];

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die("Koneksi gagal: " . $conn->connect_error);
}

if ($token == $token1) {
 

 if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    
      $target_dir = "../upload_data/";
      $terget_backup_word = '../word_soal_backup/';

      $target_file = $target_dir . basename($_FILES["word_file"]["name"]);
      $fileType = pathinfo($target_file, PATHINFO_EXTENSION);

      if ($fileType != "docx") {
          die("Format file tidak didukung! Harus .docx");
      }

      if (move_uploaded_file($_FILES["word_file"]["tmp_name"], $target_file)) {
        // Tentukan nama baru untuk file di folder backup
        $filenameNew = str_replace(' ', '_', $target_file);
        $new_backup_name = "backup_" . time() . "_" . basename($filenameNew);
        $target_backup_word = $terget_backup_word . $new_backup_name; 
        //copy($target_file, $target_backup_word);
        $mapel = fetch($conn,'mapel', ['id_mapel'=>$idSoal]);
        $arrayFileWord =[
          'id_mapel' =>$mapel['id_mapel'],
          'id_pengawas' =>$mapel['idguru'],
          'nama_mapel' =>$mapel['nama'],
          'nama' =>$new_backup_name,
          'date' => date("Y-m-d H:i:s"),
        ];
        $cek = insert($conn,'file_sola_word', $arrayFileWord);
        if($cek){
          $questions = word_file_import($target_file,$idSoal,$homeurl,$conn);

          if ($questions === "failed") {
              die("Gagal membaca file Word.");
          }
          header('location:'.$homeurl.'/'.$crew.'/?pg=banksoal&tambah=yes&ac=lihat&id='.$idSoal);
        }
        else{
          die("Gagal mengupload file.");
        }
          //echo $homeurl.'/'.$crew.'/?pg=banksoal&tambah=yes&ac=lihat&id=';
      } else {
        die("Gagal mengupload file.");
      }
  }else{
    die('errror');
  }
}