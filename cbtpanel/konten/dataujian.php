<?php
defined('APLIKASI') or exit('Anda tidak dizinkan mengakses langsung script ini!');
?>
<div class='row'>
  <div class='col-md-12'>

    <div class='box box-solid'>
      <div class='box-header with-border '>
        <h3 class='box-title'><i class='fa fa-file'></i> Data Hasil Ujian </h3>
        <div class='box-tools pull-right btn-group'>
        </div>
      </div><!-- /.box-header -->
      <div class='box-body'>
        <div id="hasilkirim"></div>
        <div id="gagalidsiswa"></div>
        <blockquote>
          Tombol Kirim Nilai, Digunakan Untuk Kirim Nilai Ke Pusat (Komputer Server)
          <br><span style="font-size: 12px; color: red">Tekan Tombol Pojok Kanan Atas => PUSAT ganti LOKAL Jika ingin masuk Mode Clint, Jika Status PUSAT makan masuk Mode SERVER</span>
        </blockquote>
        <div class=''>
          <div id='tabledataujian' class='table-responsive'>
            <table id='tabledataujian2' class='table table-bordered table-striped  table-hover'>
              <thead>
                <tr>
                  <th width='5px'>#</th>
                  <th>Jenis Ujian</th>
                  <th>Kode Ujian</th>
                  <th>Nilai</th>
                  <th>Terkirim</th>
                  <th>Aksi</th>
                </tr>
              </thead>
              <tbody>
                <?php
                $tabel = 'nilai_pindah';
                if ($pengawas['level'] == 'guru') {
                  $ujianQ = mysqli_query($koneksi, "SELECT * FROM $tabel a join mapel b ON a.id_mapel=b.id_mapel where b.idguru='$id_pengawas' group by id_ujian");
                } else {
                  $ujianQ = mysqli_query($koneksi, "SELECT * FROM $tabel a INNER JOIN mapel ON a.id_mapel=mapel.id_mapel GROUP BY a.id_mapel");
                }
                while ($ujian = mysqli_fetch_array($ujianQ)) {
                  $terkirim = mysqli_num_rows(mysqli_query($koneksi, "select * from $tabel where id_ujian='$ujian[id_ujian]' and statusSinkron='1'"));
                  //mryes
                  $cek = mysqli_num_rows(mysqli_query($koneksi, "select * from $tabel where id_ujian='$ujian[id_ujian]' and ujian_selesai is null"));

                  if ($cek <> 0) {
                    $dis = 'disabled';
                  } else {
                    $dis = '';
                  }

                  $no++;
                  $tempjawaban = mysqli_num_rows(mysqli_query($koneksi, "select * from jawaban where id_ujian='$ujian[id_ujian]'"));

                  $datanilai = mysqli_num_rows(mysqli_query($koneksi, "select * from $tabel where id_ujian='$ujian[id_ujian]'"));
                ?>
                  <tr>
                    <td><?= $no ?></td>
                    <td><?= $ujian['kode_ujian']; ?></td>
                    <td><?= $ujian['nama'] ?></td>
                    <td><?= $datanilai ?></td>
                    <td><?= $terkirim ?></td>
                    <td>
                      <button class='kirimhasil btn btn-primary btn-sm' data-id='<?= $ujian['id_ujian']; ?>' <?= $dis ?>><i class='fa fa-upload'></i> Kirim Nilai</button>
                      <!--<button data-id='$ujian[id_ujian]' class='pindahjwbn btn btn-sm btn-primary' $dis><i class='fa fa-refresh'></i> pindah Jawaban</button>-->
                      <button data-id='<?= $ujian['id_ujian'] ?>' class='hapusnilai btn btn-sm btn-danger' $dis><i class='fa fa-trash'></i> Hapus Nilai</button>
                      <!-- <button data-id='$ujian[id_ujian]' class='hapusjwbn btn btn-sm btn-danger' $dis><i class='fa fa-trash'></i> Jawaban</button> -->

                    </td>
                  </tr>
                <?php } ?>

              </tbody>
            </table>
          </div>

        </div><!-- /.box-body -->
      </div><!-- /.box -->
    </div>
  </div>
</div>
<script>
  $(document).ready(function() {
    $('#tabledataujian2').dataTable();
    $(document).on('click', '.kirimhasil', function() {

      var idujian = $(this).data('id');
      console.log(idujian);
      swal({
        title: 'Are you sure?',
        text: 'Fungsi ini akan mengirim data ke server pusat',
        type: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Ya, Kirim!'
      }).then((result) => {
        if (result.value) {
          $.ajax({
            type: 'GET',
            url: 'kirimhasil.php',
            data: 'id=' + idujian,
            beforeSend: function() {
              $('.loader').css('display', 'block');
            },
            success: function(response) {
              let message = "";
              let idGagal = "";
              console.log(response);
              response.forEach(function(item) {
                message += item.message + "\n";
                idGagal += item.idGagal + "\n";
              });
              console.log(message);
              swal({
                title: "BERHASIL",
                html: 'Proses kirim nilai berhasil di lakukan', // Ubah \n jadi <br>
                confirmButtonText: "Oke",
              });
              $('#hasilkirim').html(message.replaceAll("\n", "<br>"));
              $('#gagalidsiswa').html(idGagal.replaceAll("\n", "<br>"));
              
            },
            error: function(xhr, status, error) {

              swal({
                title: "GAGAL !!!",
                text: "Terjadi kesalahan: " + error,
                icon: "warning",
                showCancelButton: true, // Tombol "No" muncul
                confirmButtonText: "Coba Lagi",
                cancelButtonText: "No", // Ini akan menjadi tombol "No"
                dangerMode: true,
              });
            },
            complete: function() {
              $('.loader').css('display', 'none'); // Loader dihilangkan setelah request selesai
              //location.reload();
            }
          });

        }
      })

    });
    $.ajax({
      type: 'POST',
      url: 'statusserver.php',
      beforeSend: function() {
        $('#loading-image').show();
      },
      success: function(response) {
        $('#statusserver').html(response);
        $('#loading-image').hide();

      }
    });
    $(document).on('click', '.hapusnilai', function() {
      var id = $(this).data('id');
      console.log(id);
      swal({
        title: 'Apa anda yakin?',
        text: "aksi ini akan menghapus data NILAI dan JAWABAN pada ujian ini!",

        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes!'
      }).then((result) => {
        if (result.value) {
          $.ajax({
            url: 'hapusnilai.php',
            method: "POST",
            data: 'id=' + id,
            success: function(data) {
              swal({
                position: 'top-end',
                type: 'success',
                title: 'Data berhasil dihapus',
                showConfirmButton: false,
                timer: 1500
              });
              $("#tabledataujian").load(window.location + " #tabledataujian");
            }
          });
        }
      })

    });

    $(document).on('click', '.pindahjwbn', function() {
      var id = $(this).data('id');
      console.log(id);
      swal({
        title: 'Apa anda yakin?',
        text: "aksi ini akan memindahkan dari temp_jawaban ke jawaban!",

        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes!'
      }).then((result) => {
        if (result.value) {
          $.ajax({
            url: 'ambiljawaban.php',
            method: "POST",
            data: 'id=' + id,
            beforeSend: function() {
              $('.loader').css('display', 'block');

            },
            success: function(data) {
              console.log(data);
              $('.loader').css('display', 'none');
              swal({
                position: 'top-end',
                type: 'success',
                title: 'Data berhasil dipindahkan',
                showConfirmButton: false,
                timer: 1500
              });
              $("#tabledataujian").load(window.location + " #tabledataujian");
            }
          });
        }
      })

    });
  });
</script>