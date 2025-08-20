<?php
require("config/m_siswa.php");
// $db= new Budut();
$dbb= new Siswa(); 
/*---------Catatan----------------*/

/*--------------------------------*/
function getJenisSoal($jenissoal) {
  switch ($jenissoal) {
      case 1:
          return "Pilihan Ganda";
      case 2:
          return "Esai";
      case 3:
          return "Benar/Salah";
      case 4:
          return "Multiple Choice";
      default:
          return "Jenis soal tidak valid";
  }
}

?>