<?php 
/*
  Mohon untuk bisa mejaga Lisensi yang sudah di dapat dari admin
  Tidak menyebar luaskan Souce Code yang sudah di berika
  Jika Terdeteksi 1 Lisensi di gunakan berbeda Instansi 
  Makan admin akan melakukan blokir Lisensi 
  Dan akan di stop support 
  Terimakasih
*/
//======Pengaturan Koneksi Database======================================
$hostdb = 'localhost';
$userdb = 'root';
$passdb = '';
// $namadb = 'candy_redis';
$namadb = 'candy_redis_v4';
$kodeRedis = 'ruang1'; //untuk kode cache redis, isikan saja sesuka hati contoh "ruang1" jadi "ruangku" 

//koneksi database server
/*
koneksi database server di gunakan untuk menghubungkan 2 aplikasi cbt atau lebih pada 1 server utama
jadi 1 server utaman akan membagi soal jadwal dll
server cbt clint akan mengirim hasil nilai ujian ke server utama
*/
// $hostdb_server = '';
// $userdb_server = 'cbtus1';
// $passdb_server = 'cbtus1';
// $namadb_server = 'cbtus1';

//=========Pengaturan Panel Admin=========================================
/*
Di gunakan untuk mengganti nama panel adminya
Jika akan di ganti pastikan juga 
Nama foldernya di ganti juga
Folder panel adminya
*/
$crew ='cbtpanel';
$loginSistem = 2; #1 biasa web 2 exambro
$secretKey = "smkbudiutomo"; #secret key

$urlDownloadExambroStatus=1; # 1 download aktif 0 tidak aktif url di login_error.php
$urlDownloadExambro="https://drive.google.com/file/d/1VM98ff6t2J1BCTqVeW2Beje767cgaJFV/view?usp=sharing"; #pastekan di sini link download, bisa gogole drive, ondrive atau sever sendiri vps

//=========================================================================
$linkguru = 'guru'; //untuk menuju ke folder guru
$serverApiKu='server_api';


?>