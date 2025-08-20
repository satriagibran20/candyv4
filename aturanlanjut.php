<?php

//defined('APLIKASI') or exit('Anda tidak dizinkan mengakses langsung script ini!');
if(!isset($_SESSION['id_siswa'])){
  header('location:logout.php');
}else{

$ujian = $dbquery->getUjian($ac);
$idmapel = $query->id_mapel;
$kode_ujian = $query->$kode_ujian;
$tombol_selesai = $query->tombol_selsai;
$acaksoal = $query->acak;
$jenis_soal = $query->jenisSoalUjian; #1 PG, 2 EAI, 3 PG ESAI
if($tombol_selesai == 0){ $time=20; }
else{ $time = floor(($query->lama_ujian * 60)/ 1.5 ); }//7.200}

$acak_opsi = $query->acak_opsi;
$jml_opsi = $query->opsi;
$idSiswa = $_SESSION['id_siswa'];

//laod jawaban -------------------------------------------------------------------------------- 
$where_jawaban=array(
  'id_ujian' => $ac,
  'id_siswa' => $idSiswa,
  'id_mapel' => $idmapel,
  // 'jenis' => 1,
);

$where_jawabanEsai=array(
  'id_ujian' => $ac,
  'id_siswa' => $idSiswa,
  'id_mapel' => $idmapel,
  'jenis' => 2,
);

if($jenis_soal==1 or $jenis_soal==3){
    $jawaban_load = select($koneksi, 'jawaban', $where_jawaban);
    foreach ($jawaban_load as $data) :
      
      if($data['jenis'] == 1 or $data['jenis'] == 3){
        $jawabannya = $data['jawaban'];
      }
      else{
        $unserialize = unserialize($data['jawaban']);
        $jawabannyaImplode = "['" . implode("', '", $unserialize) . "']";
        // Hapus tanda kutip luar menggunakan regex
        $jawaban_clean = preg_replace("/^\[|\]$/", "", $jawabannyaImplode); 
        $jawabannya = array_map('trim', explode(",", str_replace("'", "", $jawaban_clean)));
      }
      $array_jawaban[] = array(
        'idsoal' =>$data['id_soal'],
        'jawaban' =>$jawabannya ,
        'status' =>1,
        'idsiswa' =>$data['id_siswa'],
        'idmapel' =>$data['id_mapel'],
        'id_ujian' =>$data['id_ujian'],
        'jenissoal' =>$data['jenis'],
      );
    endforeach;
    $jawabanpg = json_encode($array_jawaban,JSON_UNESCAPED_SLASHES);
}

if($jenis_soal==2){
    $jawaban_load2 = select($koneksi, 'jawaban', $where_jawabanEsai);
    foreach ($jawaban_load2 as $data) :
      $array_jawaban2[] = array(
        'idsoal' =>$data['id_soal'],
        'jawaban' =>$data['esai'],
        'status' =>1,
        'idsiswa' =>$data['id_siswa'],
        'idmapel' =>$data['id_mapel'],
        'id_ujian' =>$data['id_ujian'],
        'jenissoal' =>$data['jenis'],
      );
    endforeach;
    $jawaban_esai = json_encode($array_jawaban2);
}

try {
    // Pastikan $ujian adalah objek dan memiliki properti id_ujian
    if (isset($ujian) && isset($ujian->id_ujian) && !empty($ujian->id_ujian)) {
        $nilaidataUjian = [
            'online' => ($query->status_reset == 1) ? 1 : 0,
        ];
        $where = [
            "id_ujian" => $ujian->id_ujian
        ];

        // Simpan hasil dari updateResetLogin
        $insertnilai = $dbquery->update('nilai', $nilaidataUjian, $where);
       
        // Cek hasil update
        if ($insertnilai === true) {
            echo "Data berhasil diupdate.";
        } elseif ($insertnilai === false) {
            echo "Update gagal. Mungkin data tidak ditemukan atau terjadi kesalahan pada query.";
        } else {
            // Jika $insertnilai mengembalikan sesuatu selain true atau false, tampilkan pesan
            echo "Update menghasilkan respons yang tidak diharapkan: " . htmlspecialchars(print_r($insertnilai, true));
        }

    } else {
        throw new Exception("ID Ujian tidak tersedia atau kosong.");
    }

} catch (Exception $e) {
    // Tangkap dan tampilkan error jika ada
    echo "Terjadi kesalahan: " . $e->getMessage();
}

//laod jawaban --------------------------------------------------------------------------------

?>

<script>
  localStorage.setItem("idmapel",<?= $idmapel; ?>); 
  localStorage.setItem("warning",0); 
  localStorage.setItem("jenissoal",<?= $jenis_soal; ?>);
  localStorage.setItem("ragu",JSON.stringify([]));  
  localStorage.setItem("acak_opsi",<?= $acak_opsi;?>);
  // Waktu untuk tombol Selesai
  sessionStorage.setItem("counter",<?= $time; ?>);

  <?php if($jenis_soal==1){ ?>
  
    
    localStorage.setItem("opsi",<?= $jml_opsi;?>);
    localStorage.setItem("jumlahsoal",<?= $query->jml_soal; ?>);
    // buat storeg Jawaban PG null
    localStorage.setItem("jwbs",JSON.stringify(<?= $jawabanpg; ?>));
  <?php }
  
  if($jenis_soal==2){ ?>
    localStorage.setItem("jumlahsoalesai",<?= $query->jml_esai; ?>);
    localStorage.setItem("jwbesai",JSON.stringify(<?= $jawaban_esai; ?>)); // buat storeg Jawaban Esai null
  <?php } 
 if($jenis_soal==3){ ?>
    //pg ----------------------------
    localStorage.setItem("opsi",<?= $jml_opsi;?>);
    localStorage.setItem("jumlahsoal",<?= $query->jml_soal; ?>);  
    // buat storeg Jawaban PG null
    localStorage.setItem("jwbs",JSON.stringify(<?= $jawabanpg; ?>));
    // esai -------------------------
    localStorage.setItem("jumlahsoalesai",<?= $query->jml_esai; ?>);  
    localStorage.setItem("jwbesai",JSON.stringify(<?= $jawaban_esai; ?>)); // buat storeg Jawaban Esai null
<?php } ?>
</script>
<?php } //end if session ?>