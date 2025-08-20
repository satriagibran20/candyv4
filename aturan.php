<?php

if(!isset($_SESSION['id_siswa'])){
    header('location:logout.php');
  }else{

  $ujian = $dbquery->getUjian($ac);

  $idmapel = $ujian->id_mapel;
  $kode_ujian = $ujian->kode_ujian;
  $statusBlokir = $ujian->blokir;
  $tombol_selesai = $ujian->tombol_selsai;
  $acaksoal = $ujian->acak;  #sama
  $jenis_soal = $ujian->jenisSoalUjian; #1 PG, 2 EAI, 3 PG ESAI
  // $acak_soale = $ujian->acak; #sama
  $acak_opsi = $ujian->acak_opsi;
  $jml_opsi = $ujian->opsi;
  
  $banksoal = $dbquery->getBankSoal($idmapel);
  $soalPaket = $banksoal->soalPaket;
  
  if($tombol_selesai == 0){ $time=20; }
  else{ $time = floor(($ujian->lama_ujian * 60)/ 1.5 ); }//7.200}
  
  $where = [
    'id_mapel' => $idmapel,
    'jenis' => [1, 3, 4]
  ];
  $soal = $dbquery->getSoalByIdMapel($idmapel,$where,'soal_pg'); #ambil data sola id_soal

  if($acaksoal == 1){ shuffle($soal); } #proses acak soal
  #proses jadikan text id soal untuk simpkan ke dataabae contoh : "906,902,909,904,905,903,"
  $id_soal = '';
  foreach ($soal as $val){
    $id_soal .= $val->id_soal . ',';
  }
  #bagian soal esai ----------------------------------------------------------------------------------
  $where_esai = [
    'id_mapel' => $idmapel,
    'jenis' => [2]
  ];
  $soal_esai = $dbquery->getSoalByIdMapel($idmapel,$where_esai,'soal_esai');
  if($acaksoal == 1){ shuffle($soal_esai); } 
  $id_esai = '';
  foreach ($soal_esai as $val){
    $id_esai .= $val->id_soal . ',';
  }
 
  $pengacak=[
    'id_ujian' => $ac,
    'id_siswa' => $id_siswa,
    'id_mapel' => $idmapel,
    'id_soal' => $id_soal,
    'id_esai' => $id_esai,
  ];

  $logdata = [
    'id_siswa' => $id_siswa,
    'type' => 'testongoing',
    'text' => 'sedang ujian',
    'date' => $datetime
  ];
  $nilaidataUjian = [
    'id_mapel' => $idmapel,
    'id_ujian' => $ac,
    'id_siswa' => $id_siswa,
    'kode_ujian' => $kode_ujian,
    'KodeMataPelajaran' =>$banksoal->KodeMapel,
    'ujian_mulai' => $datetime,
    'ipaddress' => $_SERVER['REMOTE_ADDR'],
    'hasil' => $ujian->hasil,
    'online' => $reset,
    'id_soal' => $id_soal,
    'id_esai' => $id_esai,
    'nilaiPaketSoal'=>$soalPaket,
    'blokirStatus'  =>$statusBlokir,
  ];
  
  $insertnilai = $dbquery->insert('nilai', $nilaidataUjian);
 
  if ($insertnilai) {
    $dbquery->insert('log', $logdata);
    $dbquery->insert('pengacak', $pengacak);
  } 
?>
<script>
  localStorage.setItem("idmapel",<?= $idmapel; ?>);  
  localStorage.setItem("warning",0);  
  localStorage.setItem("jenissoal",<?= $jenis_soal; ?>);
  localStorage.setItem("acak_opsi",<?= $acak_opsi;?>);
  localStorage.setItem("ragu",JSON.stringify(""));  
  // Waktu untuk tombol Selesai
  sessionStorage.setItem("counter",<?= $time; ?>);

  <?php if($jenis_soal==1){ ?>
    localStorage.setItem("opsi",<?= $jml_opsi;?>);
    localStorage.setItem("jumlahsoal",<?= $ujian->jml_soal; ?>);
    // buat storeg Jawaban PG null
    localStorage.setItem("jwbs",JSON.stringify([]));
   
  <?php }
  
  if($jenis_soal==2){ ?>
    localStorage.setItem("jumlahsoalesai",<?= $ujian->jml_esai; ?>);
    localStorage.setItem("jwbesai",JSON.stringify([])); // buat storeg Jawaban Esai null

  <?php } 
  if($jenis_soal==3){ ?>
    //pg ----------------------------
    localStorage.setItem("opsi",<?= $jml_opsi;?>);
    localStorage.setItem("jumlahsoal",<?= $ujian->jml_soal; ?>);
    localStorage.setItem("jwbs",JSON.stringify([]));
    // esai -------------------------
    localStorage.setItem("jumlahsoalesai",<?= $ujian->jml_esai; ?>);
    localStorage.setItem("jwbesai",JSON.stringify([])); // buat storeg Jawaban Esai null

  <?php } ?>
</script>
<?php } //end if session ?>