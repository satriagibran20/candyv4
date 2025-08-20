<?php 
// Create ZIP file Mryes
require("../config/config.default.php");
require "../config/config.function.php";
//cek session id_suer dan id_pengawas
if($token == $token1) {
  if (isset($_POST['id'])) {
    if ($_POST['id'] == 1) { // Cek jika aksi adalah backup
        $zip = new ZipArchive();
        $filename = "backup_soal/file_pendukung.zip";
        $dir = '../files/';

        // Cek apakah folder sumber ada
        if (!is_dir($dir)) {
            echo "Folder tidak ditemukan!";
            exit;
        }

        // Buka ZIP dengan mode OVERWRITE agar file lama dihapus
        if ($zip->open($filename, ZipArchive::CREATE | ZipArchive::OVERWRITE) === TRUE) {
            $file = scandir($dir); // Scan isi folder
            
            unset($file[0], $file[1]); // Hapus array "." dan ".."

            foreach ($file as $value) {
                $cleaned_value = str_replace(' ', '_', $value); // Hilangkan spasi dari nama file
                $zip->addFile($dir . $value, $cleaned_value); // Tambahkan file ke dalam ZIP dengan nama baru
            }

            $zip->close();
            echo "Berhasil Backup File Pendukung";
        } else {
            echo "Gagal Membuat Backup!";
        }
    } elseif ($_POST['id'] == 2) { // Cek jika aksi adalah cek file backup
        $filename = "backup_soal/file_pendukung.zip";
        if (file_exists($filename)) {
            echo 1;
        } else {
            echo "File Pendukung Belum Di Backup";
        }
    } else {
        echo 100;
    }
}


    if(isset($_GET['restore'])){
      if(isset($_GET['restore'])=="yes"){ 
        $extensionList = array("zip");
        $allowed_ext_program = array('php','PHP','js');
        $allowed_ext = array('jpg', 'png', 'jpeg', 'gif', 'mp3', 'wav');

        $file_name = $_FILES['dukung']['name']; //ambil file
        
        $path = 'upload_data/'; //lokasi di tempatkan   
        
        $location = $path . $file_name; //file di taruh

        $pecah = explode(".", $file_name);
        $ekstensi = $pecah[1];
        if(in_array($ekstensi, $extensionList)){
        //jika sudah di pindah pada lokasi yang di tentukan mryes ^_^
          if(move_uploaded_file($_FILES['dukung']['tmp_name'], $location))  
          {
            
            $zip = new ZipArchive;
            $res = $zip->open($location);
            if ($res === TRUE) {

             // Unzip lokasi
             $path2 = "../files/";
              $cekno =0;
              for ($i = 0; $i <= $zip->numFiles; $i++) {
                $extensi = explode(".", $zip->getNameIndex($i));
                $file_ext = end($extensi);
                if (in_array($file_ext, $allowed_ext_program)) {
                  $cekno++;
                }
              }
             if($cekno > 0){
                echo 99;
              }
              else{
                 // Extract file nya
                 $zip->extractTo($path2);
                 $zip->close();
                 $files = scandir($path2);
                 $allowed_ext_program = array('php','PHP','js');
                 foreach ($files as $file) {
                  $tmp = explode(".", $file);
                  $file_ext = end($tmp);
                  if (in_array($file_ext, $allowed_ext_program)) {
                    $lokasifile = $path2.$file;
                    unlink($lokasifile);
                  }
                 }
                 echo 1;
                 unlink($location); 
              }
              
            } 
            else {
              unlink($location);
             echo 'Gagal Upload';
            }
          } //end move upload
        }
        else{
          echo 100;
        }  
      }
       else{
        echo 100;
       }
    }
}

else{
  jump("$homeurl");
exit;
}


?>