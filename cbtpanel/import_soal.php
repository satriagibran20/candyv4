<?php
defined('APLIKASI') or exit('Hayooo Mau Ngapain Bro ^_^!');
$id_mapel = $_GET['id'];
$mapelQ = mysqli_query($koneksi, "SELECT * FROM mapel where id_mapel='$id_mapel'");
$mapel = mysqli_fetch_array($mapelQ);
$cekmapel = mysqli_num_rows($mapelQ);
$db->DelRedisAll();
?>
<div class='row'>
  <div id="boxpesan"></div>
  <div class='col-md-6'>
  <form id="formsoalcandyredis" action='<?= $homeurl ?>/<?= $crew ?>/import_mryes/import_soal_zip.php' method='post' enctype='multipart/form-data'>
      <div class='box box-solid'>
        <div class='box-header with-border'>
          <h3 class='box-title'>Import Soal Zip (Backup Format Candy Redis)</h3>
          <div class='box-tools pull-right '>
            <button type='submit' name='submit' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Import </button>
            <a href='?pg=<?= $pg ?>' class='btn btn-sm bg-maroon' title='Batal'><i class='fa fa-times'></i></a>
          </div>
        </div><!-- /.box-header -->
        <div class='box-body'>
          <div class='form-group'>
            <label>Mata Pelajaran</label>
            <input type='hidden' name='id_mapel' class='form-control' value="<?= $mapel['id_mapel'] ?>" />
            <input type='text' name='mapel' class='form-control' value="<?= $mapel['nama'] ?>" disabled />
          </div>
          
          <div class='form-group'>
            <label>Pilih File</label>
            <input type='file' name='word_file' class='form-control' required='true' />
          </div>
          
        </div><!-- /.box-body -->
        
        <br />
      </div><!-- /.box -->
    </form>
  </div>
  <div class='col-md-6'>
    <form id="formsoalword" action='<?= $homeurl ?>/<?= $crew ?>/import_mryes/import_word.php' method='post' enctype='multipart/form-data'>
      <div class='box box-solid'>
        <div class='box-header with-border'>
          <h3 class='box-title'>Import Soal Ms Word</h3>
          <div class='box-tools pull-right '>
            <button type='submit' name='submit' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Import </button>
            <a href='?pg=<?= $pg ?>' class='btn btn-sm bg-maroon' title='Batal'><i class='fa fa-times'></i></a>
          </div>
        </div><!-- /.box-header -->
        <div class='box-body'>
          <div class='form-group'>
            <label>Mata Pelajaran</label>
            <input type='hidden' name='id_mapel' class='form-control' value="<?= $mapel['id_mapel'] ?>" />
            <input type='hidden' name='id_bank_soal' value=<?= $_REQUEST['id'] ?>>
            <input type='hidden' name='id_lokal' value='<?= $homeurl ?>'></td>
            <input type='text' name='mapel' class='form-control' value="<?= $mapel['nama'] ?>" disabled />
          </div>
          
          <div class='form-group'>
            <label>Pilih File</label>
            <input type='file' name='word_file' class='form-control' required='true' />
          </div>
          <p>
            Sebelum meng-import pastikan file yang akan anda import sudah dalam bentuk Ms. Word (.docx) dan format penulisan harus sesuai dengan yang telah ditentukan. <br />
          </p>
        </div><!-- /.box-body -->
        <div class='box-footer'>
          <a href='<?= $homeurl ?>/<?= $crew ?>/import_mryes/sola_candy_redis.docx'><i class='fa fa-file-word-o'></i> Download Format AKM</a><br>
          <a href='<?= $homeurl ?>/<?= $crew ?>/import_mryes/soal_pg.docx'><i class='fa fa-file-word-o'></i> Download Format PG</a><br>
          <a href='<?= $homeurl ?>/<?= $crew ?>/import_mryes/soal_essai.docx'><i class='fa fa-file-word-o'></i> Download Format ESAI</a><br>
          <a href='<?= $homeurl ?>/<?= $crew ?>/import_mryes/soal_pg_essai.docx'><i class='fa fa-file-word-o'></i> Download Format PG ESAI</a><br>
        </div>
        <br />
      </div><!-- /.box -->
    </form>
  </div>

  
</div>


<script>
  function notify(pesan) {
    toastr.success(pesan);
  }

  function notifygagal(pesan) {
    toastr.error(pesan);
  }
    //IMPORT FILE PENDUKUNG 
    $('#formfilesoal').on('submit', function(e) {
      e.preventDefault();
      $.ajax({
        type: 'post',
        url: 'soal/import_file.php',
        data: new FormData(this),
        processData: false,
        contentType: false,
        cache: false,
        beforeSend: function() {
          $('.loader').css('display', 'block');
        },
        success: function(response) {
          console.log(response);
          $('.loader').css('display', 'none');
          $('#boxpesan').html(response);
          if (response == 'OK') {
            notify('berhasil');
          }
          else if(response == 'BAHAYA'){
            notifygagal('Terdapat File Bahaya');
          } 
          else {
            notifygagal('gagal menyimpan');
          }
        }
      });
    });

    //IMPORT FILE PENDUKUNG 
    $('#formsoalcandy').on('submit', function(e) {
      e.preventDefault();
      $.ajax({
        type: 'post',
        url: 'soal/import_candy.php',
        data: new FormData(this),
        processData: false,
        contentType: false,
        cache: false,
        beforeSend: function() {
          $('.loader').css('display', 'block');
        },
        success: function(response) {
          $('.loader').css('display', 'none');
          $('#boxpesan').html(response);
          notify(response);
        }
      });
    });

    //IMPORT SOAL BEE
    $('#formsoalbee').on('submit', function(e) {
      e.preventDefault();
      $.ajax({
        type: 'post',
        url: 'soal/import_bee.php',
        data: new FormData(this),
        processData: false,
        contentType: false,
        cache: false,
        beforeSend: function() {
          $('.loader').css('display', 'block');
        },
        success: function(response) {
          $('.loader').css('display', 'none');
          $('#boxpesan').html(response);
          notify(response);
        }
      });
    });
  </script>