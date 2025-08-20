<?php
function array_filter_recursive(array $arr) {
  $filtered = [];
  foreach ($arr as $key => $value) {
      if (is_array($value)) {
          $value = array_filter_recursive($value);
      }
      if (!empty($value) || $value === 0 || $value === '0') { // Pertahankan 0 dan '0'
          $filtered[$key] = $value;
      }
  }
  return $filtered;
}

function parseQuestions($content) {
    $questions = [];
    $question_blocks = explode("Q:", $content);

    foreach ($question_blocks as $block) {
        if (empty($block)) continue;

        $question = [];

        // 1. Ambil teks pertanyaan utuh
        $question_text = trim($block);

        // 2. Ekstrak nomor pertanyaan
        preg_match("/^(\d+)\)/", $question_text, $number_matches);
        $question['number'] = isset($number_matches[1]) ? $number_matches[1] : "";

        // 3. Hilangkan nomor pertanyaan dari teks pertanyaan
        $question_text = preg_replace("/^(\d+)\)/", "", $question_text);

        // 4. Ekstrak teks pertanyaan (sebelum A:)
        preg_match("/(.*?)(?=[A-E]:\)|Point:|TipeSoal:|Kunci:|$)/is", $question_text, $question_matches);
        $question['question'] = isset($question_matches[1]) ? trim($question_matches[1]) : "";

        // 5. Ekstrak opsi
        $options = [];
        $option_letters = ['A', 'B', 'C', 'D', 'E'];
        foreach ($option_letters as $letter) {
            preg_match("/{$letter}:\)(.*?)(?=[A-Z]:\)|Point:|TipeSoal:|Kunci:|$)/is", $question_text, $option_matches);
            $option_text = isset($option_matches[1]) ? trim($option_matches[1]) : "";
            // Kombinasi solusi: hapus spasi, case-insensitive, dan pola yang lebih umum
            $options[$letter] = preg_replace("/\s*<a:blip.*?r:embed=\"rId8\">/i", "", $option_text);
        }
        $question['options'] = $options;

      //   // 6. Ekstrak Point
      //  preg_match("/Point:(.*?)(?=[A-Z]:\)|TipeSoal:|Kunci:|$)/is", $question_text, $point_matches);
      //  $question['point'] = isset($point_matches[1]) ? trim(str_replace("<br>", "", $point_matches[1])) : "";

        // 7. Ekstrak TipeSoal
        preg_match("/TipeSoal:(.*?)(?=[A-Z]:\)|Kunci:|$)/is", $question_text, $tipe_matches);
        $question['type'] = isset($tipe_matches[1]) ? trim(str_replace("<br>", "", $tipe_matches[1])) : "";
        
        // 8. Ekstrak Kunci
        if (preg_match("/Kunci:(.*?)(?=[A-Z]:\)|$)/is", $question_text, $kunci_matches)) {
          $question['key'] = trim(str_replace("<br>", "", $kunci_matches[1]));
        } else {
            $question['key'] = ""; // Kosongkan jika tidak ditemukan
        }

        // $questions[] = $question;
        // Tambahkan hanya jika nomor tidak kosong dan bukan indeks '0'
        if (!empty($question['number']) && $question['number'] !== "0") {
          $questions[] = $question;
      }
    }
   
    return array_values($questions);
}

function JenisSoal($type) {
  $jenis = null;
  
  switch (strtoupper($type)) {
      case "PG":
          $jenis = 1;
          break;
      case "ESSAI":
          $jenis = 2;
          break;
      case "BENAR-SALAH":
          $jenis = 3;
          break;
      case "KOMPLEK":
          $jenis = 4;
          break;
      default:
          $jenis = 1; // Default jika jenis soal tidak dikenali
  }
  
  return $jenis;
}
function fetch($conn,$table, $where = null)
  {
    $command = 'SELECT * FROM ' . $table;
    if ($where != null) {
      $value = null;
      foreach ($where as $f => $v) {
        $value .= "#" . $f . "='" . $v . "'";
      }
      $command .= ' WHERE ' . substr($value, 1);
      $command = str_replace('#', ' AND ', $command);
    }
    $sql = $conn->query($command) or die($conn->error);
    $exec = mysqli_fetch_array($sql);
    return $exec;
  }
function update($conn,$table, $data = null, $where = null)
  {
    $command = 'UPDATE ' . $table . ' SET ';
    $field = $value = null;
    foreach ($data as $f => $v) {
      $field  .= "," . $f . "='" . $v . "'";
    }
    $command .= substr($field, 1);
    if ($where != null) {
      foreach ($where as $f => $v) {
        $value .= "#" . $f . "='" . $v . "'";
      }
      $command .= ' WHERE ' . substr($value, 1);
      $command = str_replace('#', ' AND ', $command);
    }
    $exec = $conn->query($command) or die($conn->error);
    ($exec) ? $status = 1 : $status = 0;
    return $status;
  }

function insert($conn, $table, $data = null)
{
  $command = 'INSERT INTO ' . $table;
  $field = $value = null;
  foreach ($data as $f => $v) {
    $field  .= ',' . $f;
    $value  .= ", '" . $v . "'";
  }
  $command .= ' (' . substr($field, 1) . ')';
  $command .= ' VALUES(' . substr($value, 1) . ')';
  $exec = $conn->query($command) or die($conn->error);
  ($exec) ? $status = 1 : $status = 0;
  return $status;
}
function word_file_import($Filepath, $idSoal, $homeurl, $conn)
{

  $target_dir = 'upload/';
  $zip = new ZipArchive;
  if ($zip->open($Filepath) === TRUE) {
    $zip->extractTo("upload/");
    $zip->close();
  } else {
    return "failed";
  }

  $word_xml = "upload/word/document.xml";
  $word_xml_relation = "upload/word/_rels/document.xml.rels";


  if (!file_exists($word_xml)) {
    return "failed";
  }
  
  $content = file_get_contents($word_xml);
  $content = strip_tags($content, "<a:blip><w:p><w:r>");
  
  $content = preg_replace("/<w:p[^>]*>/is", "<br>", $content);
  $content = preg_replace("/<\/w:p>/is", "", $content);
  $content = preg_replace("/<w:r[^>]*>/is", "", $content);
  $content = preg_replace("/<\/w:r>/is", "", $content);
  $content = preg_replace("/<\/w:r>/is", "", $content);
  //sampai sini soal sudah di ambil berupa text
  
  $supported_image = array(
    'gif',
    'jpg',
    'jpeg',
    'png',
  );

  $xml = simplexml_load_file($word_xml_relation);

  $relation_image = array();
  #proses filter param yang mengandung gambar dari word
  foreach ($xml as $key => $qjd) {
    $ext = strtolower(pathinfo($qjd['Target'], PATHINFO_EXTENSION));
    if (in_array($ext, $supported_image)) {
      $id =  (string) $qjd['Id'];
      $target = (string) $qjd['Target'];
      $relation_image[$id] = $target;
    }
  }
  
  $word_folder = $target_dir . "word";
//   $prop_folder = $target_dir . "docProps";
//   $relat_folder = $target_dir . "_rels";
//   $content_folder = $target_dir . "[Content_Types].xml";
//   $customXml_folder = $target_dir . "customXml";

  $rand_inc_number = 1;

  foreach($relation_image as $key => $value){
    $rplc_str = '<a:blip r:embed="'.$key.'" cstate="print"/>';
		$rplc_str1 = '<a:blip r:embed="'.$key.'" cstate="print"></a:blip>';
		$rplc_str2 = '<a:blip r:embed="'.$key.'"></a:blip>';
		$rplc_str3 = '<a:blip r:embed="'.$key.'"/>';

    $ext_img2 = strtolower(pathinfo($value, PATHINFO_EXTENSION));
    if($ext_img2 =="jpeg"){ $ext_img="jpg"; }else{ $ext_img=$ext_img2; }
    $imagenew_name=time().$rand_inc_number.".".$ext_img;
    $old_path=$word_folder."/".$value;
    $new_path=dirname(__DIR__, 2) ."/files/".$imagenew_name;
    rename($old_path,$new_path); #pindah image
    $arrayFilePendukung =[
      'id_mapel' =>$idSoal,
      'nama_file' =>$imagenew_name,
    ];
    insert($conn,'file_pendukung', $arrayFilePendukung);
    // if (file_exists($old_path)) {
    //   if (rename($old_path, $new_path)) {
    //       echo "Gambar berhasil dipindahkan: " . $new_path . "<br>";
    //   } else {
    //       echo "Gagal memindahkan: " . $old_path . " -> " . $new_path . "<br>";
    //   }
    // } else {
    //     echo "File tidak ditemukan: " . $old_path . "<br>";
    // }
    $img=$imagenew_name;
		$rplc_str2."--".htmlentities($img);
    $content = str_replace($rplc_str, $img, $content);
    $content = str_replace($rplc_str1, $img, $content);
    $content = str_replace($rplc_str2, $img, $content);
    $content = str_replace($rplc_str3, $img, $content);
   
    $rand_inc_number++;
    
  }
  //mryes remove folder dari extrack soal.zip
		// rrmdir($relat_folder);
		// rrmdir($prop_folder);
		// rrmdir($content_folder);
		// rrmdir($Filepath);
  //mryes remove folder dari extrack soal.zip
  $arraySoal = parseQuestions($content);
 
  
  $dataOpsi = [
    "A" => "pilA",
    "B" => "pilB",
    "C" => "pilC",
    "D" => "pilD",
    "E" => "pilE"
  ];
  $countNotEmpty = 0;
  $finalData = [];
  foreach($arraySoal as $soal){
    $jenisSoal = JenisSoal($soal['type']);
   
    // Pisahkan teks dan gambar dari pertanyaan
    $question = $soal['question'];
    $file1 = '';
    #filter gambar untuk di taruh di db sesuai kolom gambar

    
    // Pisahkan teks dan gambar dari pertanyaan
    $question = $soal['question'];
    $file1 = '';

    // Gunakan regex untuk mencari nama file gambar dalam teks (bukan URL), termasuk <br> sebelum dan sesudahnya
    $pattern = '/(<br\s*\/?>)*\b[\w-]+\.(gif|jpg|jpeg|png)\b(<br\s*\/?>)*/i';
    
    if (preg_match($pattern, $question, $matches)) {
      $file1 = strip_tags($matches[0]); // Ambil nama file gambar tanpa <br>
      $question = preg_replace($pattern, '', $question); // Hapus gambar dan <br> yang mengelilinginya
    }
    #filter gambar untuk di taruh di db sesuai kolom gambar
    $patternBr = '/^(<br\s*\/?>)+|(<br\s*\/?>)+$/i';
    $arrayData = [
      'id_mapel'=>$idSoal,
      'nomor'=>$soal['number'],
      'soal' => addslashes(preg_replace($patternBr, '', trim($question))), // Hapus tag HTML dan spasi ekstra
      'jawaban'=>$soal['key'],
      //'point'=>$soal['point'],
      'jenis' => $jenisSoal,
    ];
    
    // Tambahkan file1 hanya jika ada gambar yang ditemukan
    if (!empty($file1)) {
      $arrayData['file1'] = $file1;
    }


    $result = [];
    // if($jenisSoal !=2){
    //   foreach ($soal['options'] as $key => $opsi) {
    //     if (isset($dataOpsi[$key])) {
    //         // Bersihkan opsi dari <br><br> dan whitespace
    //         $cleanOpsi = trim(str_replace(["<br><br>", "<br>"], "", $opsi));
    //          // Jika hasil bersih kosong, set ke null
    //          $result[$dataOpsi[$key]] = $cleanOpsi === '' ? null : $cleanOpsi;

    //         if ($jenisSoal == 4 && trim(strip_tags($opsi)) !== '') {
    //             $countNotEmpty++;
    //         }
    //     }
    //   }
    //   if($jenisSoal ==4){ #cek jika soal multipel chois tambah opsiMulti
    //     $arrayData2=[
    //       'opsiMulti' =>$countNotEmpty++,
    //     ];
    //     $arrayData = array_merge($arrayData, $arrayData2);
    //     $countNotEmpty=0;
    //   }
    // }
    if ($jenisSoal != 2) {
      $fileOptions = ['pilA' => 'fileA', 'pilB' => 'fileB', 'pilC' => 'fileC', 'pilD' => 'fileD', 'pilE' => 'fileE'];
      $countNotEmpty = 0;
  
      foreach ($soal['options'] as $key => $opsi) {
          if (isset($dataOpsi[$key])) {
              // Pencarian gambar dalam opsi (termasuk <br> sebelum dan sesudahnya)
              $pattern = '/(<br\s*\/?>)*\b[\w-]+\.(gif|jpg|jpeg|png)\b(<br\s*\/?>)*/i';
              $fileOpsi = '';
  
              if (preg_match($pattern, $opsi, $matches)) {
                  $fileOpsi = strip_tags($matches[0]); // Ambil nama file gambar tanpa <br>
                  $opsi = preg_replace($pattern, '', $opsi); // Hapus gambar dan <br> yang mengelilinginya
              }
  
              // Bersihkan opsi dari spasi berlebih tetapi tetap pertahankan HTML yang ada
              $cleanOpsi = trim($opsi);
  
              // Hanya tambahkan opsi ke result jika tidak kosong
              if ($cleanOpsi !== '') {
                  $result[$dataOpsi[$key]] = addslashes(preg_replace($patternBr, '', $cleanOpsi));
              }
  
              // Jika ada file gambar, tambahkan ke arrayData
              if (!empty($fileOpsi) && isset($fileOptions[$dataOpsi[$key]])) {
                  $arrayData[$fileOptions[$dataOpsi[$key]]] = $fileOpsi;
              }
  
              if ($jenisSoal == 4 && trim(strip_tags($opsi)) !== '') {
                  $countNotEmpty++;
              }
          }
      }
  
      if ($jenisSoal == 4) { // Cek jika soal multiple choice tambahkan opsiMulti
          $arrayData2 = [
              'opsiMulti' => $countNotEmpty,
          ];
          $arrayData = array_merge($arrayData, $arrayData2);
      }
  }
  

    
    // Gabungkan arrayData dengan result
    $finalData[] = array_merge($arrayData, $result);
    //print_r($finalData);die();
    
  }
  //print_r($finalData);die();
  $table='soal';
  foreach($finalData as $data){
    
    $where = [
      'id_mapel'=>$data['id_mapel'],
      'nomor'=>$data['nomor'],
      'jenis'=>$data['jenis']
    ];
    $cek = fetch($conn,$table, $where);
   
    if($cek){
      update($conn,$table, $data, $where);
    }
    else{
      insert($conn,$table, $data); 
    }
    
  }
  rrmdir('upload/');
  rrmdir($Filepath);
  
}
function rrmdir($dir) {
  if (!file_exists($dir)) {
      echo "Folder atau file tidak ditemukan!\n";
      return false;
  }

  // Jika ini adalah folder, hapus semua isinya terlebih dahulu
  if (is_dir($dir)) {
      $objects = scandir($dir);
      foreach ($objects as $object) {
          if ($object !== "." && $object !== "..") {
              $filePath = $dir . DIRECTORY_SEPARATOR . $object;
              if (is_dir($filePath)) {
                  rrmdir($filePath); // Hapus subfolder secara rekursif
              } else {
                  @chmod($filePath, 0777); // Ubah izin sebelum menghapus
                  @unlink($filePath); // Hapus file
              }
          }
      }
      reset($objects);
      
      @chmod($dir, 0777); // Ubah izin folder sebelum menghapus
      if (@rmdir($dir)) {
          echo "Folder berhasil dihapus: $dir\n";
          return true;
      } else {
          echo "Gagal menghapus folder: $dir. Coba cek izin atau file yang terkunci.\n";
          return false;
      }
  } else {
      @chmod($dir, 0777); // Ubah izin sebelum menghapus
      if (@unlink($dir)) {
          echo "File berhasil dihapus: $dir\n";
          return true;
      } else {
          echo "Gagal menghapus file: $dir. Coba cek izin atau file yang terkunci.\n";
          return false;
      }
  }
}