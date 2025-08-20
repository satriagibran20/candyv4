<?php
$opsiList = ['A', 'B', 'C'];
if ($opsi >= 4) $opsiList[] = 'D';
if ($opsi >= 5) $opsiList[] = 'E';

// Simpan opsi dalam array
$options = [];
foreach ($opsiList as $huruf) {
  $options[] = [
    'label' => $huruf,
    'text' => trim($data->{'pil' . $huruf}),
    'file' => $data->{"file$huruf"}
  ];
}
if ($acak_opsi == 1) {
  shuffle($options);
}
// Loop untuk menampilkan opsi dalam urutan yang sudah diacak
foreach ($options as $opt) {
  if (empty($opt['text'])) continue; // Skip opsi kosong
?>
  <tr>
    <td class="width_td">
      <label class="container">
        <input class="jawab" id="box-<?= $data->id_soal ?>-<?= $opt['label'] ?>"
          type="checkbox" value="<?= $opt['label'] ?>"
          name="jawab<?= $data->id_soal ?>">
        <span class="checkmarkbox"></span>
      </label>
    </td>
    <td>
      <span class='soal'><?= $opt['text'] ?></span>
      <?php
      if (!empty($opt['file'])) {
        $ext = pathinfo($opt['file'], PATHINFO_EXTENSION);
        if (in_array($ext, $image)) {
          echo "<a data-id='{$opt['file']}' class='foto_click' href='#' data-toggle='modal' data-target='#modalfoto' style='display:inline-block'>
                            <img src='$homeurl/files/{$opt['file']}' class='img-responsive' style='width: 20%; height: auto;'/>
                          </a>";
        } elseif (in_array($ext, $audio)) {
          echo "<audio controls>
                            <source src='$homeurl/files/{$opt['file']}' type='audio/$ext'/>
                            Your browser does not support the audio tag.
                          </audio>";
        } else {
          echo "File tidak didukung!";
        }
      }
      ?>
    </td>
  </tr>
<?php
}
?>

<script type="text/javascript">
  var cekbox = document.querySelectorAll('input[type=checkbox][name="jawab<?= $data->id_soal ?>"]');

  function changeHandler(event) {
    var checked = this.checked;
    var opsi = this.value;
    //console.log(opsi);

    var id_soal = $("#id_soal<?= $data->id_soal ?>").val();
    var id_mapel = $("#id_mapel").val();
    var id_siswa = $("#id_siswa").val();
    var id_ujian = $("#id_ujian").val();
    var jenis_soal = $("#jenis_soal<?= $data->id_soal ?>").val();
    var no_urut = $("#no_urut").val();
    var jwb = getPanjang('jwbs');
    var jwbs = get('jwbs');
    var jawaban = [];
    var jawaban1 = [];
    var array_jawab = [];

    if (checked == true) {
      if (jwb > 0) {
        var arr_r = opsi;
        array_jawab.push(arr_r);
        $.each(jwbs, function(index, obj) { //load jawaban dari localstorage
          if (obj.idsoal == id_soal) {
            $.each(obj.jawaban, function(index, objek) {
              // console.log();
              var arr = objek;
              array_jawab.push(arr);
            });
          } else {
            var arr1 = obj;
            jawaban1.push(arr1);
          }

        });
        //console.log(array_jawab);
        var arr = [{
          "idsoal": id_soal,
          "no_urut": no_urut,
          "jawaban": array_jawab,
          "status": 0,
          "idsiswa": id_siswa,
          "idmapel": id_mapel,
          "idujian": id_ujian,
          "jenissoal": jenis_soal
        }];
        var angkaBaru = jawaban1.concat(arr);
        localStorage.setItem('jwbs', JSON.stringify(angkaBaru));
      } else {
        //jika jawban tidak ada di localstorage
        array_jawab = [opsi];
        var arr = {
          "idsoal": id_soal,
          "no_urut": no_urut,
          "jawaban": array_jawab,
          "status": 0,
          "idsiswa": id_siswa,
          "idmapel": id_mapel,
          "idujian": id_ujian,
          "jenissoal": jenis_soal
        };
        jawaban.push(arr);
        localStorage.setItem('jwbs', JSON.stringify(jawaban));
      }
    } else {
      $.each(jwbs, function(index, obj) { //load jawaban dari localstorage
        if (obj.idsoal == id_soal) {
          // const indexnya = obj.jawaban.findIndex(jawabnya => jawabnya === opsi);
          // obj.jawaban.splice(obj, indexnya);
          // //console.log(obj.jawaban);
          // array_jawab = obj.jawaban;
          $.each(obj.jawaban, function(index, objek) {
            if (objek != opsi) {
              var arr = objek;
              array_jawab.push(arr);
            }
          });

        } else {
          var arr1 = obj;
          jawaban1.push(arr1);
        }

      });
      //console.log(array_jawab);

      var arr = {
        "idsoal": id_soal,
        "no_urut": no_urut,
        "jawaban": array_jawab,
        "status": 0,
        "idsiswa": id_siswa,
        "idmapel": id_mapel,
        "idujian": id_ujian,
        "jenissoal": jenis_soal
      };
      var angkaBaru = jawaban1.concat(arr);

      localStorage.setItem('jwbs', JSON.stringify(angkaBaru));

    }

  }
  Array.prototype.forEach.call(cekbox, function(box) {
    box.addEventListener('click', changeHandler);

  });

  <?php //-------load jawaban saat refres atau ganti soal ---------------- 
  ?>
  var jawabox = JSON.parse(localStorage.getItem("jwbs"));
  var idsoalbox = "<?= $data->id_soal ?>";
  $.each(jawabox, function(index, obj) {
    if (idsoalbox == obj.idsoal) {
      $.each(obj.jawaban, function(index, objek) {
        $("#box-" + obj.idsoal + "-" + objek).prop("checked", true);
      });
    }
  });
  <?php //-------load jawaban saat refres atau ganti soal ---------------- 
  ?>
</script>