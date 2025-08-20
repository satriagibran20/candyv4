<?php
require "../config/config.redis.php";

$redis = new Budut();

header('Content-Type: application/json; charset=utf-8');

/**
 * Mengambil data dari tabel tertentu dalam database.
 *
 * @param mysqli $connection Koneksi database.
 * @param string $table Nama tabel.
 * @return array Data dari tabel.
 */
function fetchData($connection, $table) {
    $data = [];
    $sql = "SELECT * FROM $table";
    $result = $connection->query($sql) or die($connection->error);
    while ($row = $result->fetch_assoc()) {
        $data[] = $row;
    }
    return $data;
}

/**
 * Membuat respons JSON.
 *
 * @param int $status Kode status HTTP.
 * @param string $pesan Pesan respons.
 * @param array $data Data yang akan dikirim dalam respons.
 * @return string JSON encoded string.
 */
function createResponse($status, $pesan, $data = []) {
    return json_encode([
        'status' => $status,
        'pesan' => $pesan,
        'data' => $data
    ]);
}

if (!empty($_GET['id'])) {
    if ($setting['db_token'] == $_GET['id']) {
        $kelas = fetchData($redis->con, 'kelas');
        $jurusan = fetchData($redis->con, 'pk');
        $sesi = fetchData($redis->con, 'sesi');
        $ruang = fetchData($redis->con, 'ruang');
        $server = fetchData($redis->con, 'server');

        $data_json = [
            'data_kelas' => [
                'jumlah' => count($kelas),
                'data' => $kelas,
            ],
            'data_jurusan' => [
                'jumlah' => count($jurusan),
                'data' => $jurusan,
            ],
            'data_sesi' => [
                'jumlah' => count($sesi),
                'data' => $sesi,
            ],
            'data_ruang' => [
                'jumlah' => count($ruang),
                'data' => $ruang,
            ],
            'data_server' => [
                'jumlah' => count($server),
                'data' => $server,
            ],
        ];

        // Menggunakan return dari createResponse dan echo di sini
        echo createResponse(200, 'berhasil', [
            'aksi' => 'data_master',
            'jumlah' => count($data_json),
            'datanya' => $data_json
        ]);
    } else {
        // Menggunakan return dari createResponse dan echo di sini
        echo createResponse(203, 'Token Tidak Sesuai');
    }
} else {
    // Menggunakan return dari createResponse dan echo di sini
    echo createResponse(203, 'Token Kosong');
}