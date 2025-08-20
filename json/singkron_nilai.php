<?php 
require "../config/config.redis.php";

$redis= new Budut();
// Fungsi untuk mendapatkan token dari header
function getBearerToken() {
  $headers = getallheaders();
  if (!isset($headers['Authorization'])) {
      return null;
  }
  
  // Format header Authorization: Bearer TOKEN
  if (preg_match('/Bearer\s(\S+)/', $headers['Authorization'], $matches)) {
      return $matches[1];
  }
  
  return null;
}


if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
  http_response_code(405);
  echo json_encode(["status" => "error", "message" => "Method Not Allowed"]);
  exit;
}

try {
  // Mengambil token dari request header
  $token = getBearerToken();
  
  if (!$token) {
      throw new Exception("Unauthorized: Token tidak diberikan.", 401);
  }

  // Validasi token dengan Redis
  if ($token !== $redis->TokenValidasi()) {
      throw new Exception("Unauthorized: Token tidak valid.", 401);
  }

  // Mengambil JSON dari request body
  $inputJSON = file_get_contents('php://input');
  $dataDecode = json_decode($inputJSON, true);

  if (!isset($dataDecode['data']) || !is_array($dataDecode['data'])) {
      throw new Exception("Bad Request: Data tidak ditemukan atau format tidak valid.", 400);
  }

  $dataArray = $dataDecode['data'];
  $successCount = 0;
  $updateCount = 0;
  $failedRecords = [];
  $successRecords = [];
  
  
//   echo json_encode([
//     "status" => "success",
//     "message" => json_encode($dataArray)
// ]);
// die();
  if (!isset($dataDecode['data']) || !is_array($dataDecode['data'])) {
    http_response_code(403);
    echo json_encode(["status" => "error", "message" => "Invalid data format"]);
    die();
  }

  foreach ($dataArray as $key=>$row) {

      // Validasi data utama
      if (!isset($row['id_ujian'], $row['id_mapel'], $row['id_siswa'])) {
          $failedRecords[] = ["row" => $row, "error" => "Data utama tidak lengkap"];
          continue;
      }

      $where = [
          "id_ujian" => $row['id_ujian'],
          "id_mapel" => $row['id_mapel'],
          "id_siswa" => $row['id_siswa'],
      ];

      $arrayInsertUpdate = [
          "id_ujian" => $row['id_ujian'],
          "id_mapel" => $row['id_mapel'],
          "id_siswa" => $row['id_siswa'],
          "kode_ujian" => $row['kode_ujian'] ?? null,
          "KodeMataPelajaran" => $row['KodeMataPelajaran'] ?? null,
          "ujian_mulai" => $row['ujian_mulai'] ?? null,
          "ujian_berlangsung" => $row['ujian_berlangsung'] ?? null,
          "ujian_selesai" => $row['ujian_selesai'] ?? null,
          "jml_benar" => $row['jml_benar'] ?? 0,
          "jml_salah" => $row['jml_salah'] ?? 0,
          "nilai_esai" => $row['nilai_esai'] ?? 0,
          "bobot" => $row['bobot'] ?? 0,
          "skorMurni" => $row['skorMurni'] ?? 0,
          "skor" => $row['skor'] ?? 0,
          "total" => $row['total'] ?? 0,
          "status" => $row['status'] ?? 0,
          "ipaddress" => $row['ipaddress'] ?? null,
          "hasil" => $row['hasil'] ?? null,
          "jawaban" => addslashes($row['jawaban'] ?? ""),
          "jawaban_esai" => addslashes($row['jawaban_esai'] ?? ""),
          "online" => $row['online'] ?? null,
          "blok" => $row['blok'] ?? null,
          "id_soal" => $row['id_soal'] ?? null,
          "id_opsi" => $row['id_opsi'] ?? null,
          "id_esai" => $row['id_esai'] ?? null,
          "nilai_esai2" => $row['nilai_esai2'] ?? 0,
          "selesai" => $row['selesai'] ?? 0,
          "cek_tombol_selesai" => $row['cek_tombol_selesai'] ?? null,
          "nilaiPaketSoal" => $row['nilaiPaketSoal'] ?? 0,
          "statusSinkron" => 1,
      ];

      try {
        $cekData = $redis->fetch('nilai_pindah', $where);
        if($cekData){
          $updateCount++;
          $ex = $redis->update('nilai_pindah', $arrayInsertUpdate, $where);
        }
        else{
          $successCount++;
          $ex = $redis->insert('nilai_pindah', $arrayInsertUpdate);
        }
        $successRecords[] =[
          "id_siswa" => $row['id_siswa'],
          "id_ujian" => $row['id_ujian'],
        ];
      } catch (Exception $e) {
        $failedRecords[]=[
          "id_siswa" => $row['id_siswa'],
        ];
      }
     
  }
  http_response_code(200);
  echo json_encode([
    "status" => "success",
    'insert'=>$successCount,
    'update'=>$updateCount,
    "message" => "$successCount insert dan $updateCount update",
    "success_records" => json_encode($successRecords),
    "failed_records" => json_encode($failedRecords)
  ]);
  exit();
} catch (Exception $e) {
  http_response_code($e->getCode() ?: 500);
  echo json_encode([
      "status" => "error",
      "message" => $e->getMessage()
  ]);
}

?>