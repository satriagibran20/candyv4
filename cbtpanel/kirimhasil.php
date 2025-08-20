<?php
include("core/c_admin.php");
require("../config/functions.crud.php");
$idujian = $_GET['id'];
header('Content-Type: application/json');
(isset($_SESSION['id_pengawas'])) ? $id_pengawas = $_SESSION['id_pengawas'] : $id_pengawas = 0;
($id_pengawas == 0) ? header('location:index.php') : null;

if ($token == $token1) {
  //get data nilai dari local
  $nilai_local = select($koneksi, 'nilai_pindah', array('selesai' => 1, 'id_ujian' => $idujian));
  
  // Pastikan data tidak kosong sebelum dikirim
  if (!empty($nilai_local)) {
    $chunk_size = 1; // Mengirim 100 data per request
    
    // URL API server pusat
    $url_api = 'https://candy_redis_v4.test/json/singkron_nilai.php';
    $total_data = count($nilai_local);
    $total_batch = ceil($total_data / $chunk_size);
    $result = [];
    for ($i = 0; $i < $total_batch; $i++) {
        // Ambil 100 data per iterasi
        $offset = $i * $chunk_size;
        $data_batch = array_slice($nilai_local, $offset, $chunk_size);

        // Konversi batch ke format JSON
        $dataArray = [
            "status" => "success",
            "data"   => $data_batch, // Hanya mengirim batch saat ini!
        ];
        $data_json = json_encode($dataArray);
       
        if ($data_json === false) {
            echo "Batch ke-" . ($i + 1) . " gagal dikonversi ke JSON.\n";
            continue;
        }

        $retry = 0;
        $max_retries = 3; // Maksimal percobaan ulang 3 kali
        $success = false;

        while ($retry < $max_retries && !$success) {
            // Inisialisasi cURL
            $ch = curl_init($url_api);

            // Konfigurasi cURL
            curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
            curl_setopt($ch, CURLOPT_POST, true);
            curl_setopt($ch, CURLOPT_POSTFIELDS, $data_json);
            curl_setopt($ch, CURLOPT_HTTPHEADER, [
                'Content-Type: application/json',
                'Content-Length: ' . strlen($data_json),
                'Authorization: Bearer ' . $token // Ganti dengan API key jika diperlukan
            ]);
            curl_setopt($ch, CURLOPT_TIMEOUT, 30); // Timeout 30 detik
            
            // Eksekusi cURL
            $response = curl_exec($ch);
            $http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
            
            if (curl_errno($ch)) {
                echo "Batch ke-" . ($i + 1) . " gagal dikirim. Error cURL: " . curl_error($ch) . "\n";
                curl_close($ch);
                $retry++;
                sleep(1); // Tunggu 1 detik sebelum mencoba kembali
                continue;
            }
            
            curl_close($ch);
            
            // Konversi respons menjadi array PHP
            $responseData = json_decode($response, true);
            
            if ($http_code == 200 && isset($responseData['status']) && $responseData['status'] === "success") {

              $respnSuccessData = $responseData['success_records'];
              $respnSuccessDataCount = count($respnSuccessData);
              if($respnSuccessDataCount > 0){
                
                foreach(json_decode($respnSuccessData,true) as $row){
                  $where = [
                    'id_ujian' => $row['id_ujian'], 
                    'id_siswa' => $row['id_siswa']
                  ];
                  $dataupdate = [
                    'statusSinkron' =>1,
                  ];
                  update($koneksi, 'nilai_pindah', $dataupdate,$where);
                }
              }
              $pesan = [
                'message'=>"Proses ke-" . ($i + 1)." || ".  ($responseData['message'] ?? 'Sukses') ,
                'idGagal'=>$responseData['failed_records'],
              ];
              
              $success = true;
            } else {
                $errorMessage = $responseData['message'] ?? "Tidak ada pesan kesalahan.";
                $pesan = [
                  'message'=>"Proses ke-" . ($i + 1) . " gagal dikirim. Kode HTTP: " . $http_code . " - Pesan: " . $errorMessage  ,
                  'idGagal'=>$responseData['failed_records'],
                ];
                $retry++;
                sleep(1); // Tunggu 1 detik sebelum mencoba kembali
            }
            $result[] = $pesan;
            
        }
       
        // Jika semua percobaan gagal, hentikan proses untuk menghindari pengulangan tanpa henti
        // if (!$success) {
        //     echo "Gagal mengirim batch ke-" . ($i + 1) . " setelah $max_retries percobaan. Proses dihentikan";
        //     break;
        // }

        // Opsional: Tambahkan jeda untuk menghindari overloading server
        usleep(500000); // 0.5 detik
    }
    http_response_code(200);
    echo json_encode($result); 
    exit;
} else {
    echo "Tidak ada data untuk dikirim.";
    exit;
}

}else{
  jump("$homeurl");
  exit;
}