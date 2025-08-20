<?php
defined('APLIKASI') or exit('Anda tidak dizinkan mengakses langsung script ini!');
/*-------------
$ac = aksi yang di perintah
aksi
  1.input -> inputsmk.php bagian edit soal atau input
  2.hapusbank
  3.lihat
  4.hapusfile
  5.importsoal
  6.dulikat 

  ------------*/
//setting up one redis-----------------------------------------


$pesan = '';
$value = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM mapel WHERE id_mapel='$id'"));
$tgl_ujian = explode(' ', $value['tgl_ujian']);
if ($ac == '') :

  //myes tempat untuk edit bank soal tambah bank soal 

  //aksi untuk edi soal
  if (isset($_POST['editbanksoal'])) :
    $id = $_POST['idm'];
    $kode_bank = $_POST['kode_bank'];
    $KodeMapel = $_POST['nama'];
    // $nama = str_replace("'", "&#39;", $nama);
    if ($setting['jenjang'] == "SMK") {
      $idpk = $_POST['id_pk'];
    } else {
      if ($_POST['id_pk'] == 'khusus') {
        $idpk = "khusus";
      } else {
        $idpk = "semua";
      }
    }
    $jml_soal = $_POST['jml_soal'];
    $jml_esai = $_POST['jml_esai'];
    $bobot_pg = $_POST['bobot_pg'];
    $bobot_esai = $_POST['bobot_esai'];
    // $tampil_pg = $_POST['tampil_pg'];
    // $tampil_esai = $_POST['tampil_esai'];
    $tampil_pg = $_POST['jml_soal'];
    $tampil_esai = $_POST['jml_esai'];
    $level = $_POST['level'];
    $status = $_POST['status'];
    $opsi = $_POST['opsi'];
    $guru = $_POST['guru'];
    $jenisSoal = $_POST['jnSoal'];
    $soalagama = $_POST['soalagama'];
    $jenisagama = $_POST['jenisagama'];
    $paketsoal = $_POST['paketsoal'];

    $kelas = serialize($_POST['kelas']);
    //tampung siswa
    if ($_POST['siswa'] == null) {
      $siswa = null;
    } else {
      $siswa = serialize($_POST['siswa']);
    }

    if ($pengawas['level'] == 'admin') {
      $db->DelRedisAll();
      $data = array(
        'idpk' => $idpk,
        'nama' => $kode_bank,
        'level' => $level,
        'jml_soal' => $jml_soal,
        'jml_esai' => $jml_esai,
        'status' => $status,
        'idguru' => $guru,
        'bobot_pg' => $bobot_pg,
        'bobot_esai' => $bobot_esai,
        'tampil_pg' => $tampil_pg,
        'tampil_esai' => $tampil_esai,
        'kelas' => $kelas,
        'siswa' => $siswa,
        'opsi' => $opsi,
        'jenisSoalUjian' => $jenisSoal,
        'soalAgama' => $soalagama,
        'soalAgamaList' => $jenisagama,
        'soalPaket'    => $paketsoal,
      );
      $where = array(
        'id_mapel' => $id
      );
      $exec = $db->update('mapel', $data, $where);
      if ($exec == 1) {
        $info = info("Gagal menyimpan!", "NO");
      } else {
        jump("?pg=$pg");
      }
    } elseif ($pengawas['level'] == 'guru') {
      $db->DelRedisAll();
      $exec = mysqli_query($koneksi, "UPDATE mapel SET idpk='$idpk',nama='$kode_bank',level='$level',jml_soal='$jml_soal',jml_esai='$jml_esai',status='$status',bobot_pg='$bobot_pg',bobot_esai='$bobot_esai',tampil_pg='$tampil_pg',tampil_esai='$tampil_esai',kelas='$kelas',opsi='$opsi',siswa='$siswa',jenisSoalUjian=$jenisSoal,soalAgama='$soalagama',soalAgamaList='$jenisagama',soalPaket='$paketsoal' WHERE id_mapel='$id'");
      (!$exec) ? $info = info("Gagal menyimpan!", "NO") : jump("?pg=$pg");
    }
  endif;
  // aksi untuk tambah soal
  if (isset($_POST['tambahsoal'])) :
    $kode_bank = $_POST['kode_bank'];
    $KodeMapel = $_POST['nama'];
    // $nama = str_replace("'", "&#39;", $nama);
    if ($setting['jenjang'] == "SMK") {
      $id_pk = $_POST['id_pk'];
    } else {
      if ($_POST['id_pk'] == 'khusus') {
        $id_pk = "khusus";
      } else {
        $id_pk = "semua";
      }
    }
    $jml_esai = $_POST['jml_esai'];
    $jml_soal = $_POST['jml_soal'];
    $bobot_pg = $_POST['bobot_pg'];
    $bobot_esai = $_POST['bobot_esai'];
    // $tampil_pg = $_POST['tampil_pg'];
    // $tampil_esai = $_POST['tampil_esai'];
    $tampil_pg = $_POST['jml_soal'];
    $tampil_esai = $_POST['jml_esai'];
    $level = $_POST['level'];
    $status = $_POST['status'];
    $opsi = $_POST['opsi'];
    $jenisSoal = $_POST['jnSoal'];
    $soalagama = $_POST['soalagama'];
    $jenisagama = $_POST['jenisagama'];
    $paketsoal = $_POST['paketsoal'];

    $kelas = serialize($_POST['kelas']);
    if ($_POST['siswa'] == null) {
      $siswa = null;
    } else {
      $siswa = serialize($_POST['siswa']);
    }

    $cek = mysqli_num_rows(mysqli_query($koneksi, "SELECT * FROM mapel WHERE nama='$kode_bank' and level='$level' and kelas='$kelas'"));
    if ($pengawas['level'] == 'admin') {
      $guru = $_POST['guru'];
      if ($cek > 0) :
        $pesan = "<div class='alert alert-warning alert-dismissible'><button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button><i class='icon fa fa-info'></i>Maaf Kode Mapel - Level - Kelas Soal Sudah ada !</div>";
      else :
        $db->DelRedisAll();

        $data = array(
          'idpk' => $id_pk,
          'nama' => $kode_bank,
          'KodeMapel' => $KodeMapel,
          'jml_soal' => $jml_soal,
          'jml_esai' => $jml_esai,
          'level' => $level,
          'status' => $status,
          'idguru' => $guru,
          'bobot_pg' => $bobot_pg,
          'bobot_esai' => $bobot_esai,
          'tampil_pg' => $tampil_pg,
          'tampil_esai' => $tampil_esai,
          'kelas' => $kelas,
          'opsi' => $opsi,
          'siswa' => $siswa,
          'jenisSoalUjian' => $jenisSoal,
          'soalAgama' => $soalagama,
          'soalAgamaList' => $jenisagama,
          'soalPaket'    => $paketsoal,
        );

        $exec = $db->insert('mapel', $data);

        if ($exec == 1) {
          $pesan = "<div class='alert alert-success alert-dismissible'><button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button><i class='icon fa fa-info'></i>Data Berhasil ditambahkan ..</div>";
        } else {
          $pesan = "<div class='alert alert-danger alert-dismissible'><button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button><i class='icon fa fa-info'></i>Gagal Menyimpan Data ..</div>";
          //$pesan = $exec;
        }
      endif;
    } elseif ($pengawas['level'] == 'guru') {
      if ($cek > 0) :
        $pesan = "<div class='alert alert-warning alert-dismissible'>
          <button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button>
          <i class='icon fa fa-info'></i>
          Maaf Kode Mapel - Level - Kelas Sudah ada !
          </div>";
      else :
        $db->DelRedisAll();
        $data = array(
          'idpk' => $id_pk,
          'nama' => $kode_bank,
          'KodeMapel' => $KodeMapel,
          'jml_soal' => $jml_soal,
          'jml_esai' => $jml_esai,
          'level' => $level,
          'status' => $status,
          'idguru' => $id_pengawas,
          'bobot_pg' => $bobot_pg,
          'bobot_esai' => $bobot_esai,
          'tampil_pg' => $tampil_pg,
          'tampil_esai' => $tampil_esai,
          'kelas' => $kelas,
          'opsi' => $opsi,
          'siswa' => $siswa,
          'jenisSoalUjian' => $jenisSoal,
          'soalAgama' => $soalagama,
          'soalAgamaList' => $jenisagama,
          'soalPaket'    => $paketsoal,
        );

        $exec = $db->insert('mapel', $data);
        if ($exec == 1) {
          $pesan = "<div class='alert alert-success alert-dismissible'><button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button><i class='icon fa fa-info'></i>Data Berhasil ditambahkan ..</div>";
        } else {
          $pesan = "<div class='alert alert-danger alert-dismissible'><button type='button' class='close' data-dismiss='alert' aria-hidden='true'>×</button><i class='icon fa fa-info'></i>Gagal Menyimpan Data ..</div>";
        }
      endif;
    }
  endif;

?>
  <div class='row'>
    <div class='col-md-12'><?= $pesan ?>
      <div class='box box-solid '>
        <div class='box-header with-border '>
          <h3 class='box-title'><i class='fa fa-briefcase'></i> Data Bank Soal </h3>&nbsp;&nbsp;&nbsp;<!-- <a class='btn btn-sm btn-flat btn-primary' data-toggle='modal' data-backdrop='static' data-target='#infojadwal'><i class='glyphicon glyphicon-info-sign'></i> <span class='hidden-xs'>Info Bank Soal</span></a> -->
          <div class='box-tools pull-right '>
            <?php if ($setting['server'] == 'pusat') : ?>
              <button id='btnhapusbank' class='btn btn-sm btn-danger'><i class='fa fa-trash'></i> <span class='hidden-xs'>Hapus</span></button>
              <button class='btn btn-sm btn-success' data-toggle='modal' data-target='#tambahbanksoal'><i class='glyphicon glyphicon-plus'></i> <span class='hidden-xs'>Tambah Bank Soal</span></button>
                <?php if($pengawas['level'] == "admin"): ?>
                  <?php if($setting['lockBankSoal'] == 1): ?>
                    <button id='buka_semua_soal' class='btn btn-sm btn-info'><i class='fa fa-lock-open'></i> <span class='hidden-xs'>Buka Semua Bank Soal</span></button>
                  <?php else: ?>
                    <button id='kunci_semua_soal' class='btn btn-sm btn-danger'><i class='fa fa-lock'></i> <span class='hidden-xs'>Kunci Semua Bank Soal</span></button>
                  <?php endif; ?>
                <?php endif; ?>
            <?php endif ?>
          </div>
        </div><!-- /.box-header -->
        <div class='box-body'>
          <div class="row" style="padding-bottom: 20px;">
            <div class="col-md-2">
              <label>Ganti Status Bank Soal di Pilih</label><br>
              <select class="form-control select2" id="changestatus">
                <option>Pilih</option>
                <option value="1">AKTIF</option>
                <option value="0">TIDAK</option>
              </select>
            </div>
          </div>
          <span>Silahkan Nonaktifkan Bank Soal yang tidak terpakai atau tidak sesuai </span>
          <div id='tablereset' class='table-responsive'>
            <table id='tabel_soal' class='table table-bordered table-striped'>
              <thead>
                <tr>
                  <th width='5px'><input type='checkbox' id='ceksemua'></th>
                  <th width='5px'>#</th>
                  <th>Mata Pelajaran </th>
                  <th>Soal PG</th>
                  <th>Paket</th>
                  <th>Soal Esai</th>
                  <th>Kelas</th>
                  <th>Guru</th>
                  <th>Status</th>
                  <?php if ($setting['server'] == 'pusat') : ?>
                    <th>Aksi</th>
                  <?php endif ?>
                </tr>
              </thead>
              <tbody>
                <?php

                $mapelQ = $db->getBankSoal($pengawas['id_pengawas']);
                foreach ($mapelQ as $mapels) {
                  $cek = mysqli_num_rows(mysqli_query($koneksi, "SELECT * FROM soal WHERE id_mapel='$mapels->id_mapel'"));
                  $no++;
                ?>
                  <tr>
                    <td><input type='checkbox' name='cekpilih[]' class='cekpilih' id='cekpilih-$no' value="<?= $mapels->id_mapel ?>"></td>
                    <td><?= $no ?></td>
                    <td>
                      <?php
                      if ($mapels->idpk == 'semua') :
                        $jur = 'Semua';
                      else :
                        $jur = $mapels->idpk;
                      endif;
                      ?>
                      <b><small class='label bg-purple'><?= $mapels->nama_mapel ?></small></b>
                      <small class='label label-primary'><?= $mapels->mapel_level ?></small>
                      <small class='label label-primary'><?= $jur ?></small>
                      <b><small class='label bg-purple'><?= $mapels->nama_matapelajaran ?></small></b>
                    </td>
                    <td>
                      <small class='label label-warning'><?= $mapels->tampil_pg ?>/<?= $mapels->jml_soal ?></small>
                      <small class='label label-danger'><?= $mapels->bobot_pg ?> %</small>
                      <small class='label label-danger'><?= $mapels->opsi ?> opsi</small>
                    </td>
                    <td><small class='label label-primary'>paket <?= $mapels->soalPaket ?></small></td>
                    <td>
                      <small class='label label-warning'><?= $mapels->tampil_esai ?>/<?= $mapels->jml_esai ?></small>
                      <small class='label label-danger'><?= $mapels->bobot_esai ?> %</small>
                    </td>
                    <td>
                      <?php
                      $dataArray = unserialize($mapels->kelas);
                      foreach ($dataArray as $key => $value) :
                        echo "<small class='label label-success'>$value </small>&nbsp;";
                      endforeach;
                      ?>
                    </td>
                    <?php
                    if ($cek <> 0) {
                      if ($mapels->status == '0') :
                        $status = '<label class="label label-danger">non aktif</label>';
                      else :
                        $status = '<label class="label label-success"> aktif </label>';
                      endif;
                    } else {
                      $status = '<label class="label label-warning"> Soal Kosong </label>';
                    }
                    ?>
                    <td>
                      <small class='label label-primary'><?= $mapels->nama ?></small>
                    </td>
                    <td style="text-align:center">
                      <?= $status ?>
                    </td>
                    <?php if ($setting['server'] == 'pusat') : ?>
                      <td style="text-align:center">
                        <div class=''>
                        <?php if($setting['lockBankSoal'] == 0): ?>
                          <a title="Lihat Soal" href='?pg=<?= $pg ?>&ac=lihat&id=<?= $mapels->id_mapel ?>'><button class='btn btn-flat btn-success btn-flat btn-xs'><i class='fa fa-search'></i></button></a>
                              <?php if ($mapels->statusLock == 0) : ?>
                                <?php if ($pengawas['level'] == "admin") : ?>
                                  <button title="tutup kunci" data-soal="<?= $mapels->id_mapel ?>" class='btn btn-danger btn-flat btn-xs tutup-kunci'><i class='fa fa-lock'></i></button>
                                <?php endif ?>
                                <a title="Upload Soal" href='?pg=<?= $pg ?>&ac=importsoal&id=<?= $mapels->id_mapel ?>'><button class='btn btn-info btn-flat btn-xs'><i class='fa fa-upload'></i></button></a>
                                <button title="duplikat Bank Soal Dengan Soalnya" data-soal="<?= $mapels->id_mapel ?>" href="#" class='btn btn-danger btn-flat btn-xs duplikat_soal'><i class='fa fa-copy '></i></button>
                                <button title="duplikat Bank Soal" data-soal="<?= $mapels->id_mapel ?>" href="#" class='btn btn-success btn-flat btn-xs duplikat_bank'><i class='fa fa-file'></i></button>
                                <a title="Edit Bank Soal"><button class='btn btn-warning btn-flat btn-xs' data-toggle='modal' data-target='#editbanksoal<?= $mapels->id_mapel ?>'><i class='fa fa-edit'></i></button></a>
                              <?php else : ?>
                                <?php if ($pengawas['level'] == "admin") : ?>
                                  <button title="buka kunci" data-soal="<?= $mapels->id_mapel ?>" class='btn btn-info btn-flat btn-xs buka-kunci'><i class='fa fa-lock-open'></i></button>
                                <?php endif ?>
                              <?php endif ?>
                            <?php endif ?>
                        </div>
                      </td>
                    <?php endif ?>
                    <!--Upl SQL-->
                    <div class='modal fade' id='imporsql<?= $mapels->id_mapel ?>' style='display: none;'>
                      <div class='modal-dialog'>
                        <div class='modal-content'>
                          <div class='modal-header bg-blue'>
                            <button class='close' data-dismiss='modal'><span aria-hidden='true'><i class='glyphicon glyphicon-remove'></i></span></button>
                            <h3 class='modal-title'>Import SQL</h3>
                          </div>
                          <form action='' method='post' enctype="multipart/form-data">
                            <div class='modal-body'>
                              <input type='hidden' id='idm' name='idm' value='<?= $mapels->id_mapel ?>' />
                              <label for="sqlFile">Pilih File SQL:</label>
                              <input class='form-control' type="file" name="sqlFile" id="sqlFile" accept=".sql" required>
                              <br>
                              <center><button class='btn btn-success' type="submit" name="restore" id="restore">Proses</button></center>
                            </div>
                          </form>
                        </div>
                      </div>
                    </div>
                    <!-- edit bang soal mryes -->
                    <div class='modal fade' id='editbanksoal<?= $mapels->id_mapel ?>' style='display: none;'>
                      <div class='modal-dialog'>
                        <div class='modal-content'>
                          <div class='modal-header bg-blue'>
                            <button class='close' data-dismiss='modal'><span aria-hidden='true'><i class='glyphicon glyphicon-remove'></i></span></button>
                            <h3 class='modal-title'>Edit Bank Soal</h3>
                          </div>
                          <form action='' method='post'>
                            <div class='modal-body'>
                              <input type='hidden' id='idm' name='idm' value='<?= $mapels->id_mapel ?>' />
                              <div class='form-group'>
                                <label>Nama Mapel</label>
                                <input disabled="disabled" value="<?= $mapels->nama_matapelajaran ?>" class='form-control'>
                              </div>
                              <div class='form-group'>
                                <label>Kode Bank Soal | <i>Gunkan Huruf Kapital</i> | Buat Kode Seunik Mungkin dan jangan ada Spasi</label>
                                <input value="<?= $mapels->nama_mapel ?>" placeholder="Misal: BINDO_XITK4 atau MTK_XAK2" type='text' id='kode_bank' name='kode_bank' class='form-control' required='true' />
                              </div>


                              <div class='form-group'>
                                <div class='row'>
                                  <?php if ($setting['jenjang'] == 'SMK') : ?>
                                    <div class='col-md-4'>
                                      <label>Program Keahlian</label>
                                      <select name='id_pk' class='form-control' required='true'>
                                        <option value='semua'>Semua</option>
                                        <?php
                                        $pkQ = mysqli_query($koneksi, "SELECT * FROM pk ORDER BY program_keahlian ASC");
                                        while ($pk = mysqli_fetch_array($pkQ)) : ($pk['id_pk'] == $mapels->idpk) ? $s = 'selected' : $s = '';
                                          echo "<option value='$pk[id_pk]' $s>$pk[program_keahlian]</option>";
                                        endwhile;
                                        ?>
                                      </select>
                                    </div>
                                  <?php endif; ?>
                                  <div class='col-md-4'>
                                    <label>Paket Soal</label>
                                    <select name='paketsoal' class='form-control' required='true'>
                                      <option <?php selectAktif($mapels->soalPaket, 'A') ?> value="A">PAKET A</option>
                                      <option <?php selectAktif($mapels->soalPaket, 'B') ?> value="B">PAKET B</option>
                                      <option <?php selectAktif($mapels->soalPaket, 'C') ?> value="C">PAKET C</option>
                                      <option <?php selectAktif($mapels->soalPaket, 'D') ?> value="D">PAKET D</option>
                                    </select>
                                  </div>
                                  <div class='col-md-4'>
                                    <label>Jenis Soal</label>
                                    <select name='jnSoal' class='form-control' required='true'>
                                      <option <?php selectAktif($mapels->jenisSoalUjian, 1) ?> value="1">HANYA SOAL PG </option>
                                      <option <?php selectAktif($mapels->jenisSoalUjian, 2) ?> value="2">HANYA SOAL ESAI</option>
                                      <option <?php selectAktif($mapels->jenisSoalUjian, 3) ?> value="3">SOAL PG & ESAI </option>
                                      <!-- <option <?php selectAktif($mapels->jenisSoalUjian, 0) ?> value="0">Opss Pilih Jenis Soal</option> -->
                                    </select>
                                  </div>
                                </div>
                              </div>

                              <div class='form-group'>
                                <div class="row">
                                  <div class='col-md-6'>
                                    <label>Kategori Soal</label>
                                    <select name='soalagama' class='form-control' required='true'>
                                      <option <?php selectAktif($mapels->soalAgama, 0) ?> value="0">Umum</option>
                                      <option <?php selectAktif($mapels->soalAgama, 1) ?> value="1">Soal Agama</option>
                                    </select>
                                  </div>
                                  <div class='col-md-6'>
                                    <label>Pilih Agama</label>
                                    <select name='jenisagama' class='form-control'>
                                      <option <?php selectAktif($mapels->soalAgamaList, "umum") ?> value="umum">Umum</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "islam") ?> value="islam">Islam</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "protestan") ?> value="protestan">Protestan</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "katolik") ?> value="katolik">Katolik</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "hindu") ?> value="hindu">Hindu</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "buddha") ?> value="buddha">Buddha</option>
                                      <option <?php selectAktif($mapels->soalAgamaList, "khonghucu") ?> value="khonghucu">Khonghucu</option>
                                    </select>
                                  </div>
                                </div>
                              </div>
                              <div class='form-group'>
                                <div class='row'>
                                  <div class='col-md-6'>
                                    <label>Pilih Level</label>
                                    <select name='level' class='form-control'>
                                      <option value='semua'>Semua Level</option>
                                      <?php
                                      $lev = mysqli_query($koneksi, "SELECT * FROM level");
                                      while ($level = mysqli_fetch_array($lev)) : ($level['kode_level'] == $mapels->level) ? $s = 'selected' : $s = '';
                                        echo "<option value='$level[kode_level]' $s>$level[kode_level]</option>";
                                      endwhile;
                                      ?>
                                    </select>
                                  </div>
                                  <div class='col-md-6'>
                                    <label>Pilih Kelas</label><br>
                                    <select name='kelas[]' class='form-control select2 ' style='width:100%' multiple required='true'>
                                      <option value='semua'>Semua Kelas</option>
                                      <option value='khusus'>Khusus</option>
                                      <?php $lev = mysqli_query($koneksi, "SELECT * FROM kelas"); ?>
                                      <?php while ($kelas = mysqli_fetch_array($lev)) : ?>
                                        <?php if (in_array($kelas['id_kelas'], unserialize($mapels->kelas))) : ?>
                                          <option value="<?= $kelas['id_kelas'] ?>" selected><?= $kelas['id_kelas'] ?></option>"
                                        <?php else : ?>
                                          <option value="<?= $kelas['id_kelas'] ?>"><?= $kelas['id_kelas'] ?></option>"
                                        <?php endif; ?>
                                      <?php endwhile ?>
                                    </select>
                                  </div>
                                </div>
                              </div>
                              <div class='form-group'>
                                <div class='row'>
                                  <div class='col-md-12'>
                                    <label>Pilih Siswa</label><br>
                                    <select name='siswa[]' class='form-control select2 ' style='width:100%' multiple>
                                      <option value='semua'>Semua Siswa</option>
                                      <?php $lev = mysqli_query($koneksi, "SELECT * FROM siswa"); ?>
                                      <?php while ($kelas = mysqli_fetch_array($lev)) : ?>
                                        <?php if (in_array($kelas['id_siswa'], unserialize($mapels->siswa))) : ?>
                                          <option value="<?= $kelas['id_siswa'] ?>" selected><?= $kelas['nama'] ?></option>"
                                        <?php else : ?>
                                          <option value="<?= $kelas['id_siswa'] ?>"><?= $kelas['nama'] ?></option>"
                                        <?php endif; ?>
                                      <?php endwhile ?>
                                    </select>
                                    <span style="color: red;">Jika Untuk Siswa Tertentu Pilih Program Keahli dan Level Pilih Semua, Kelas Pilih Khusus, Kemudia Silahkan Pilih Siswa, Bisa Ketik Langsung Namanya</span>
                                  </div>
                                </div>
                              </div>

                              <div class='form-group'>
                                <div class='row'>
                                  <div class='col-md-4'>
                                    <label>Jumlah Soal PG</label>
                                    <input type='number' name='jml_soal' class='form-control' value="<?= $mapels->jml_soal ?>" required='true' />
                                  </div>
                                  <div class='col-md-4'>
                                    <label>Bobot Soal PG %</label>
                                    <input type='number' name='bobot_pg' class='form-control' value="<?= $mapels->bobot_pg ?>" required='true' />
                                  </div>
                                  <div style="display: none;" class='col-md-4'>
                                    <label>Soal Tampil</label>
                                    <input type='number' name='tampil_pg' class='form-control' value="<?= $mapels->tampil_pg ?>" required='true' />
                                  </div>
                                  <div class='col-md-3'>
                                    <label>Opsi</label>
                                    <select name='opsi' class='form-control'>
                                      <?php
                                      $opsi = array("3", "4", "5");
                                      for ($x = 0; $x < count($opsi); $x++) {
                                        if ($mapels->opsi == $opsi[$x]) :
                                          echo "<option value='$opsi[$x]' selected>$opsi[$x]</option>";
                                        else :
                                          echo "<option value='$opsi[$x]'>$opsi[$x]</option>";
                                        endif;
                                      }
                                      ?>
                                    </select>
                                  </div>
                                </div>
                              </div>
                              <div class='form-group'>
                                <div class='row'>
                                  <div class='col-md-6'>
                                    <label>Jumlah Soal Essai</label>
                                    <input type='number' name='jml_esai' class='form-control' value="<?= $mapels->jml_esai ?>" required='true' />
                                  </div>
                                  <div class='col-md-6'>
                                    <label>Bobot Soal Essai %</label>
                                    <input type='number' name='bobot_esai' class='form-control' value="<?= $mapels->bobot_esai ?>" required='true' />
                                  </div>
                                  <div style="display: none;" class='col-md-4'>
                                    <label>Soal Tampil</label>
                                    <input type='number' name='tampil_esai' class='form-control' value="<?= $mapels->tampil_esai ?>" required='true' />
                                  </div>
                                </div>
                              </div>
                              <div class='form-group'>
                                <div class='row'>
                                  <?php if ($pengawas['level'] == 'admin') : ?>
                                    <div class='col-md-6'>
                                      <label>Guru Pengampu</label>
                                      <select name='guru' class='form-control' required='true'>
                                        <?php
                                        $guruku = mysqli_query($koneksi, "SELECT * FROM pengawas where level='guru' order by nama asc");
                                        while ($guru = mysqli_fetch_array($guruku)) {
                                          ($guru['id_pengawas'] == $mapels->idguru) ? $s = 'selected' : $s = '';
                                          echo "<option value='$guru[id_pengawas]' $s>$guru[nama]</option>";
                                        }
                                        ?>
                                      </select>
                                    </div>
                                  <?php endif; ?>
                                  <div class='col-md-6'>
                                    <label>Status Soal <?= $mapels->status ?></label>
                                    <select name='status' class='form-control' required='true'>
                                      <option <?php selected1($mapels->status) ?> value='1'>Aktif</option>
                                      <option <?php selected0($mapels->status) ?> value='0'>Non Aktif</option>
                                    </select>
                                  </div>
                                </div>
                              </div>
                            </div>
                            <div class='modal-footer'>
                              <button type='submit' name='editbanksoal' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Simpan</button>
                            </div>
                          </form>
                        </div>
                      </div>
                    </div>
                  </tr>
                <?php } ?>
              </tbody>
            </table>
          </div>
        </div><!-- /.box-body -->
      </div><!-- /.box -->
    </div>
    <div class='modal fade' id='infojadwal' style='display: none;'>
      <div class='modal-dialog'>
        <div class='modal-content'>
          <div class='modal-header bg-maroon'>
            <button class='close' data-dismiss='modal'><span aria-hidden='true'><i class='glyphicon glyphicon-remove'></i></span></button>
            <h4 class='modal-title'><i class="fas fa-business-time fa-fw"></i> Infromasi Jadwal</h4>
          </div>
          <!-- tambah jadwal mryes -->
          <div class='modal-body'>
            <p>
              Warna <span style="color: blue;">BIRU</span> untuk Jadwal Siswa Semua
              <br>Pilih Keahlian Semua, Level Semua, Kelas Semua, Siswa Kosong
              <hr>
              Warna <span style="color: red;">MERAH</span> untuk Jadwal Khusus Siswa Tertentu Tapi Semua (Global)
              <br>Pilih Keahlian Semua, Level Semua, Kelas Khusus, Siswa Pilih Siswa yang akan di tampilkan soal
              <hr>
              Warna <span style="color: blueviolet;">UNGU</span> untuk Jadwal Khusus Siswa Tertentu pada Kelas Tertentu
              <br>Pilih Keahlian Semua, Level Semua, Kelas Pilih Kelas yang di pilih, Siswa Pilih Siswa yang akan di tampilkan soal
              <hr>
              Warna <span style="color: green;">Hijau</span> untuk Jadwal Khusus Kelas Tertentu<br>
              Pilih Keahlian Semua, Level Semua, Kelas Pilih Kelas yang akan di tampilkan soal, Siswa Kosong
              <hr>
            </p>
          </div>
        </div>
      </div>
    </div>
  </div>
  <!-- maryes tambah bank soal -->
  <div class='modal fade' id='tambahbanksoal' style='display: none;'>
    <div class='modal-dialog'>
      <div class='modal-content'>
        <div class='modal-header bg-blue'>
          <button class='close' data-dismiss='modal'><span aria-hidden='true'><i class='glyphicon glyphicon-remove'></i></span></button>
          <h3 class='modal-title'>Tambah Bank Soal</h3>
        </div>
        <form action='' method='post'>
          <div class='modal-body'>
            <div class='form-group'>
              <div class='row'>
                <div class='col-md-6'>
                  <label>Kode Bank Soal | <i>Gunkan Huruf Kapital</i></label>
                  <input placeholder="Misal: BINDO_XITK4 atau MTK_XAK2" type='text' id='kode_bank' name='kode_bank' class='form-control' required='true' />
                  <label>Buat Kode Unik dan jangan ada Spasi</label>
                </div>
                <div class='col-md-6'>
                  <label>Jenis Soal</label>
                  <select name='jnSoal' class='form-control' required='true'>
                    <option value="1">HANYA SOAL PG </option>
                    <option value="2">HANYA SOAL ESAI</option>
                    <option value="3">SOAL PG & ESAI </option>
                    <option value="0">Opss Pilih Jenis Soal</option>
                  </select>
                </div>
              </div>
            </div>
            <div class='form-group'>
              <label>Mata Pelajaran</label>
              <select name='nama' class='form-control' required='true'>
                <option value=''></option>";
                <?php
                $pkQ = mysqli_query($koneksi, "SELECT * FROM mata_pelajaran ORDER BY nama_mapel ASC");
                while ($pk = mysqli_fetch_array($pkQ)) {
                  echo "<option value='$pk[kode_mapel]'>$pk[nama_mapel]</option>";
                }
                ?>
              </select>
            </div>

            <div class='form-group'>
              <div class='row'>
                <?php if ($setting['jenjang'] == 'SMK') : ?>
                  <div class='col-md-3'>
                    <label>Program Keahlian</label>
                    <select name='id_pk' class='form-control' required='true'>
                      <option value='semua'>Semua</option>
                      <?php
                      $pkQ = mysqli_query($koneksi, "SELECT * FROM pk ORDER BY program_keahlian ASC");
                      while ($pk = mysqli_fetch_array($pkQ)) :
                        echo "<option value='$pk[id_pk]'>$pk[program_keahlian]</option>";
                      endwhile;
                      ?>
                    </select>
                  </div>
                <?php endif; ?>
                <div class='col-md-3'>
                  <label>Paket Soal</label>
                  <select name='paketsoal' class='form-control' required='true'>
                    <option value="A">PAKET A</option>
                    <option value="B">PAKET B</option>
                    <option value="C">PAKET C</option>
                    <option value="D">PAKET D</option>
                  </select>
                </div>
                <div class='col-md-3'>
                  <label>Paket Agama</label>
                  <select name='soalagama' class='form-control' required='true'>
                    <option value="0">Umum</option>
                    <option value="1">Soal Agama</option>
                  </select>
                </div>
                <div class='col-md-3'>
                  <label>Pilih Agama</label>
                  <select name='jenisagama' class='form-control'>
                    <option value="umum">Umum</option>
                    <option value="islam">Islam</option>
                    <option value="protestan">Protestan</option>
                    <option value="katolik">Katolik</option>
                    <option value="hindu">Hindu</option>
                    <option value="buddha">Buddha</option>
                    <option value="khonghucu">Khonghucu</option>
                  </select>
                </div>
              </div>
            </div>
            <div class='form-group'>
              <div class='row'>
                <div class='col-md-6'>
                  <label>Level Soal</label>
                  <select name='level' id='soallevel' class='form-control' required='true'>
                    <option value=''></option>
                    <option value='semua'>Semua</option>
                    <?php
                    $lev = mysqli_query($koneksi, "SELECT * FROM level");
                    while ($level = mysqli_fetch_array($lev)) {
                      echo "<option value='$level[kode_level]'>$level[kode_level]</option>";
                    }
                    ?>
                  </select>
                </div>
                <div class='col-md-6'>
                  <label>Pilih Kelas</label><br>
                  <select name='kelas[]' id='soalkelas' class='form-control select2' multiple='multiple' style='width:100%' required='true'>
                  </select>
                </div>
              </div>
            </div>
            <div class='form-group'>
              <div class='row'>
                <div class='col-md-12'>
                  <label>Pilih Siswa</label><br>
                  <select name='siswa[]' class='form-control select2 ' style='width:100%' multiple>
                    <option value='semua'>Semua Siswa</option>
                    <?php $lev = mysqli_query($koneksi, "SELECT * FROM siswa"); ?>
                    <?php while ($kelas = mysqli_fetch_array($lev)) : ?>
                      <?php if (in_array($kelas['id_siswa'], unserialize($mapel['kelas']))) : ?>
                        <option value="<?= $kelas['id_siswa'] ?>" selected><?= $kelas['nama'] ?></option>"
                      <?php else : ?>
                        <option value="<?= $kelas['id_siswa'] ?>"><?= $kelas['nama'] ?></option>"
                      <?php endif; ?>
                    <?php endwhile ?>
                  </select>
                  <span style="color: red;">Jika Untuk Siswa Tertentu Pilih Program Keahli dan Level Pilih Semua, Kelas Pilih Khusus, Kemudia Silahkan Pilih Siswa, Bisa Ketik Langsung Namanya</span>
                </div>
              </div>
            </div>

            <div class='form-group'>
              <div class='row'>
                <div class='col-md-4'>
                  <label>Jumlah Soal PG</label>
                  <input type='number' id='soalpg' name='jml_soal' class='form-control' required='true' />
                </div>
                <div class='col-md-4'>
                  <label>Bobot Soal PG %</label>
                  <input type='number' name='bobot_pg' class='form-control' required='true' />
                </div>
                <div style="display: none;" class='col-md-4'>
                  <label>Soal Tampil</label>
                  <input type='number' id='tampilpg' name='tampil_pg' class='form-control' required='true' />
                </div>
                <div class='col-md-4'>
                  <label>Opsi</label>
                  <select name='opsi' class='form-control'>
                    <option value='3'>3</option>
                    <option value='4'>4</option>
                    <option value='5'>5</option>
                  </select>
                </div>
              </div>
            </div>
            <div class='form-group'>
              <div class='row'>
                <div class='col-md-6'>
                  <label>Jumlah Soal Essai</label>
                  <input type='number' id='soalesai' name='jml_esai' class='form-control' required='true' />
                </div>
                <div class='col-md-6'>
                  <label>Bobot Soal Essai %</label>
                  <input type='number' name='bobot_esai' class='form-control' required='true' />
                </div>
                <div style="display: none;" class='col-md-4'>
                  <label>Soal Tampil</label>
                  <input type='number' id='tampilesai' name='tampil_esai' class='form-control' required='true' />
                </div>
              </div>
            </div>
            <div class='form-group'>
              <div class='row'>
                <?php if ($pengawas['level'] == 'admin') : ?>
                  <div class='col-md-6'>
                    <label>Guru Pengampu</label>
                    <select name='guru' class='form-control' required='true'>
                      <?php
                      $guruku = mysqli_query($koneksi, "SELECT * FROM pengawas where level='guru' order by nama asc");
                      while ($guru = mysqli_fetch_array($guruku)) {
                        echo "<option value='$guru[id_pengawas]'>$guru[nama]</option>";
                      }
                      ?>
                    </select>
                  </div>
                <?php endif; ?>
                <div class='col-md-6'>
                  <label>Status Soal</label>
                  <select name='status' class='form-control' required='true'>
                    <option value='1'>Aktif</option>
                    <option value='0'>Non Aktif</option>
                  </select>
                </div>
              </div>
            </div>
          </div>
          <div class='modal-footer'>
            <button type='submit' name='tambahsoal' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Simpan</button>
          </div>
        </form>
      </div>
    </div>
  </div>
<?php elseif ($ac == 'input') : ?>
  <?php

  #jika jenis soal 3 (benar salah)
  $jenis = $_GET['jenis'];
  if ($jenis == 2 or $jenis == 1) {
    include 'inputsmk.php';
  } elseif ($jenis == 3 or $jenis == 4) {
    #mryes 02-01-2023
    #tambah soal benar salah -->
    include 'input_lampungTimur.php';
  } else {
    include 'inputsmk.php';
  }

  ?>
  <script>
    function addParam(currentUrl, key, val) {
      var url = new URL(currentUrl);
      url.searchParams.set(key, val);
      return url.href;
    }

    $("#jenissoal").change(function() {
      var id = $(this).val();
      var currentUrl = window.location.href;
      var key = "jenis";
      var val = id;
      var newUrl = addParam(currentUrl, key, val);
      window.location.href = newUrl;
      //console.log(url);
    });
  </script>
<?php elseif ($ac == 'hapusbank') : ?>
  <?php
  $kode = $_GET['id'];
  $exec = mysqli_query($koneksi, "DELETE FROM soal WHERE id_mapel='$_GET[id]'");
  $db->DelRedisAll();

  $queryFile = "SELECT * FROM file_pendukung WHERE id_mapel IN ($kode)";
  $resultFile = mysqli_query($koneksi, $queryFile);
  while ($row = mysqli_fetch_assoc($resultFile)) {
    $file_path = '../files/' . $row['nama_file'];
    // Cek apakah file ada sebelum dihapus
    if (file_exists($file_path)) {
      unlink($file_path); // Hapus file dari folder penyimpanan
    }
  }
  $exec = mysqli_query($koneksi, "DELETE FROM file_pendukung WHERE id_mapel='$_GET[id]'");
  $query = "SELECT * FROM file_sola_word WHERE id_mapel IN ($kode)";
  $result = mysqli_query($koneksi, $query);
  while ($row = mysqli_fetch_assoc($result)) {
    $file_path = 'word_soal_backup/' . $row['nama'];
    // Cek apakah file ada sebelum dihapus
    if (file_exists($file_path)) {
      unlink($file_path); // Hapus file dari folder penyimpanan
    }
  }
  $exec = mysqli_query($koneksi, "DELETE FROM file_sola_word WHERE id_mapel='$_GET[id]'");
  jump(" ?pg=$pg&ac=lihat&id=$_GET[id]");
  ?>
<?php elseif ($ac == 'lihat') :
  include 'lihtaSoalLamungTImur.php';
?>
<?php elseif ($ac == 'hapusfile') : ?>
  <?php
  $jenis = $_GET['jenis'];
  $id = $_GET['id'];
  $file = $_GET['file'];
  $soal = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM soal WHERE id_soal='$id'"));
  (file_exists("../files/" . $soal[$file])) ? unlink("../files/" . $soal[$file]) : null;
  mysqli_query($koneksi, "UPDATE soal SET $file='' WHERE id_soal='$id'");
  jump("?pg=$pg&ac=input&paket=$soal[paket]&id=$soal[id_mapel]&no=$soal[nomor]&jenis=$jenis");
  ?>
<?php elseif ($ac == 'importsoal') : ?>
  <?php include "import_soal.php"; ?>
<?php elseif ($ac == 'soaltemp') : ?>
  <?php include "soal_temp.php"; ?>
<?php elseif ($ac == 'duplikat') : ?>
  <?php include "duplikasi_soal.php"; ?>
<?php endif; ?>

<script type="text/javascript">
  $('#tabel_soal').dataTable({
    "pageLength": 25
  });
  $('#tabel_soal2').dataTable({
    "pageLength": 25
  });
  //jquery untuk proses duplikasi 
  $(document).on('click', '.duplikat_bank', function() {
    var idmapel = $(this).data('soal');
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=bank',
      data: 'idmapel=' + idmapel,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Duplikat Bank Soal');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error');
        }
      }
    });
  });
  $(document).on('click', '.duplikat_soal', function() {
    var idmapel = $(this).data('soal');
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=soal',
      data: 'idmapel=' + idmapel,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Duplikat Bank Soal Dan Soal nya');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error ! '.respon);
        }
      }
    });
  });
  
  $(document).on('click', '#kunci_semua_soal', function() {
    var idd = 1;
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=kunci_semua',
      data: 'idd=' + idd,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Kunci Semua Bank Soal');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error');
        }
      }
    });
  });
  $(document).on('click', '#buka_semua_soal', function() {
    var idd = 0;
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=buka_semua',
      data: 'idd=' + idd,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Buka Semua Bank Soal');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error');
        }
      }
    });
  });
  $(document).on('click', '.buka-kunci', function() {
    var idmapel = $(this).data('soal');
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=buka',
      data: 'idmapel=' + idmapel,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Buka Bank Soal');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error');
        }
      }
    });
  });
  $(document).on('click', '.tutup-kunci', function() {
    var idmapel = $(this).data('soal');
    $.ajax({
      type: 'POST',
      url: 'c_aksi.php?banksoal=kunci',
      data: 'idmapel=' + idmapel,
      beforeSend: function() {
        $('.loader').css('display', 'block');
      },
      success: function(respon) {
        $('.loader').css('display', 'none');
        if (respon == 1) {
          toastr.success('Berhasil Kunci Bank Soal');
          setTimeout(function() {
            location.reload(1);
          }, 1000);
        } else {
          toastr.error('Opsss Error');
        }
      }
    });
  });
  $(document).on('change', '#changestatus', function() {
    var status = $(this).val();
    //-----------------------------------
    i = 0;
    id_array = new Array();
    $("input.cekpilih:checked").each(function() {
      id_array[i] = $(this).val();
      i++;
    });
    //-----------------------------------

    swal({
      title: 'Ganti Status Bank Soal ' + i,
      text: 'Apakah kamu yakin akan mengganti status bank soal',
      type: 'warning',
      showCancelButton: true,
      confirmButtonColor: '#3085d6',
      cancelButtonColor: '#d33',
      confirmButtonText: 'Ya, Ganti!'
    }).then((result) => {
      if (result.value) {
        $.ajax({
          url: 'c_aksi.php?banksoal=status',
          data: {
            status: status,
            data: id_array
          },
          type: "POST",
          success: function(respon) {
            console.log(respon);
            if (respon == 1) {
              toastr.success('Berhasil Ganti Status');
              setTimeout(function() {
                location.reload(1);
              }, 1000);
            } else {
              toastr.error('Opsss Error');
            }
          }
        })
      }
    });


  });
  $(function() {
    $("#btnhapusbank").click(function() {
      i = 0;
      id_array = new Array();
      $("input.cekpilih:checked").each(function() {
        id_array[i] = $(this).val();
        i++;
      });
      swal({
        title: 'Bank Soal Terpilih ' + i,
        text: 'Apakah kamu yakin akan menghapus data bank soal yang sudah dipilih  ini ?? Karna Semua Data Soal, Data Ujian, Data Jawaban, Data Nilai Akan di Hapus !! Pastika Sudah Backup Database ',
        type: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Ya, Hapus!'
      }).then((result) => {
        if (result.value) {
          $.ajax({
            url: 'hapusbanksoal.php',
            data: "kode=" + id_array,
            type: "POST",
            success: function(respon) {
              console.log(respon);
              if (respon == 1 || respon == 11) {
                $("input.cekpilih:checked").each(function() {
                  $(this).parent().parent().remove('.cekpilih').animate({
                    opacity: "hide"
                  }, "slow");
                });
                toastr.success('Data Berhasil Di Hapus');
                setTimeout(function() {
                  location.reload(1);
                }, 1000);
              }
            }
          })
        }
      });
      return false;
    });
  });
</script>