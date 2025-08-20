<?php
require("../config/config.default.php");
require("../config/config.function.php");
require("../config/functions.crud.php");
require("../config/dis.php");

$id_pengawas = $_SESSION['id_pengawas'] ?? 0;
if ($id_pengawas == 0) {
  header('location:login.php');
  exit;
}

$id_mapel = $_GET['id'];
$pengawas = fetch($koneksi, 'pengawas', ['id_pengawas' => $id_pengawas]);
$mapel = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM mapel WHERE id_mapel='$id_mapel'"));
$jurusan = ($mapel['idpk'] == '0') ? 'Semua Jurusan' : $mapel['idpk'];
$guru = fetch($koneksi, 'pengawas', ['id_pengawas' => $mapel['idguru']]);
$setting = fetch($koneksi, 'setting');

$ajaran = (date('m') >= 7) ? date('Y') . "/" . (date('Y') + 1) : (date('Y') - 1) . "/" . date('Y');
?>
<!DOCTYPE html>
<html lang="id">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Print Soal</title>
  <style>
    * {
      margin: auto;
      padding: 0;
      line-height: 100%;
    }

    td {
      padding: 1px 3px;
    }

    .garis {
      border: 1px solid #000;
      border-left: 0;
      border-right: 0;
      margin: 5px 0;
    }
  </style>
</head>

<body>
  <table style="width:100%">
    <tr>
      <td rowspan="4" width="120" align="center">
        <img src="../dist/img/logo2.png?date=<?= time(); ?>" height="75px">
      </td>
      <td colspan="2" align="center">
        <h1 style="font-size: 21px;"><?= $setting['header'] ?></h1>
        <h1 style="font-size: 30px;"><?= $setting['sekolah'] ?></h1>
        <h1 style="font-size: 23px;"><?= $setting['nama_ujian'] ?></h1>
        <h1 style="font-size: 18px;">Tahun Pelajaran <?= $ajaran ?></h1>
      </td>
      <td rowspan="4" width="120" align="center">
        <img src="<?= $homeurl . '/' . $setting['logo'] ?>" height="75px">
      </td>
    </tr>
  </table>

  <div class="garis"></div>

  <table>
    <tr>
      <td width="200">Mata Pelajaran</td>
      <td>:</td>
      <td width="200"> <?= $mapel['nama'] ?> </td>
    </tr>
    <tr>
      <td>Tingkat | Jurusan</td>
      <td>:</td>
      <td><?= $mapel['level'] ?> | <?= $jurusan ?></td>
    </tr>
    <tr>
      <td>Pembuat Soal</td>
      <td>:</td>
      <td><?= $guru['nama'] ?></td>
    </tr>
  </table>

  <div class="garis"></div>




  <?php
  $nomer = 1;
  $sql = mysqli_query($koneksi, "SELECT * FROM soal WHERE id_mapel=$id_mapel AND jenis IN (1, 3, 4, 5) ORDER BY nomor");
  if (mysqli_num_rows($sql) > 0) {
  ?>
    <!-- Soal Pilihan Ganda -->
    <div style="margin-left: 10px;">
      <h3><b>Soal Pilihan Ganda</b></h3>
      <?php
      while ($sp = mysqli_fetch_array($sql)) {
      ?>
        <table style="margin-bottom: 15px; margin-left: 15px;">
          <tr>
            <td width="25" valign="top"><?= $nomer . '.'; ?></td>
            <td>
              <?php if (!empty($sp['file'])): ?>
                <div>
                  <img src="<?= $homeurl ?>/files/<?= $sp['file'] ?>" style="max-width:50px; margin-top:5px;">
                </div>
              <?php endif; ?>
              <?= $sp['soal'] ?>
              <?php if (!empty($sp['file1'])): ?>
                <div>
                  <img src="<?= $homeurl ?>/files/<?= $sp['file1'] ?>" style="max-width:50px; margin-top:5px;">
                </div>
              <?php endif; ?>

              <table style="margin: 8px 0;">
                <?php
                $pilihan = ['A' => 'pilA', 'B' => 'pilB', 'C' => 'pilC', 'D' => 'pilD', 'E' => 'pilE'];
                foreach ($pilihan as $key => $value) {
                  $pilihanTeks = !empty($sp[$value]) ? $sp[$value] : ''; // Isi teks jawaban jika ada
                  $filePath = !empty($sp['file' . $key]) ? $sp['file' . $key] : ''; // Cek keberadaan file
                  
                  if ($pilihanTeks !== '' || $filePath !== '') { // Tampilkan jika teks atau file ada
                ?>
                    <tr>
                      <td width="25" valign="top"><b><?= $key . '.' ?></b></td>
                      <td>
                        <?= $pilihanTeks ?>
                        <?php if ($filePath !== ''): ?>
                          <div>
                            <img src="<?= $homeurl ?>/files/<?= $filePath ?>" style="max-width:50px; margin-top:3px;">
                          </div>
                        <?php endif; ?>
                      </td>
                    </tr>
                <?php
                  }
                }
                ?>
              </table>

            </td>
          </tr>
        </table>
        <table width='100%' border='0'>
            <tr>
                <td width='30px'>&nbsp;</td>
                <td width='4px' valign='top'>Kunci:</td>
                <td width='300px' colspan='2' valign='top'><strong><?= $sp['jawaban']?></strong></td>
            </tr>
          </table><br/>
      <?php
        $nomer++;
      }
      ?>
    </div>
  <?php
  }
  ?>


  <!-- Soal Essai -->
  <?php
  $sql_esai = mysqli_query($koneksi, "SELECT * FROM soal WHERE id_mapel=$id_mapel AND jenis='2' ORDER BY nomor");
  if (mysqli_num_rows($sql_esai) > 0) {
  ?>
    <div style="margin-left: 10px;">
      <h3><b>Soal Essai</b></h3>

      <?php
      $nomer = 1;
      while ($sp = mysqli_fetch_array($sql_esai)) {
      ?>
        <table style="margin-bottom: 10px; margin-left: 15px;">
          <tr>
            <td width="25" valign="top"><?= $nomer . '.'; ?></td>
            <td>
              <?php if (!empty($sp['file'])): ?>
                <div>
                  <img src="<?= $homeurl ?>/files/<?= $sp['file'] ?>" style="max-width:50px; margin-top:5px;">
                </div>
              <?php endif; ?>
              <?= $sp['soal'] ?>
              <?php if (!empty($sp['file1'])): ?>
                <div>
                  <img src="<?= $homeurl ?>/files/<?= $sp['file1'] ?>" style="max-width:50px; margin-top:5px;">
                </div>
              <?php endif; ?>
            </td>
          </tr>
        </table>
        
      <?php
        $nomer++;
      }
      ?>
    </div>
  <?php } ?>
</body>
<script>
  window.onload = function() {
    window.print();
  };
  window.onafterprint = function() {
    window.close();
  };
</script>

</html>