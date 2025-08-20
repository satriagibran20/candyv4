<?php
header('Content-Type: application/json');

require "vendor/autoload.php";
include 'config/setting_url.php';

use RedisClient\RedisClient;

// Ambil semua headers
$headers = getallheaders();
$userAgent = isset($headers['User-Agent']) ? $headers['User-Agent'] : '';

// Cek apakah User-Agent berasal dari aplikasi Exambro
if (strpos($userAgent, 'Exambro') !== false) {
    if (isset($setting['fax'])) {
        $redis = new RedisClient();
        $key = "password_exambro";

        // Jika password sudah disimpan di Redis
        if ($redis->exists($key)) {
            $cachedData = json_decode($redis->get($key), true);

            echo json_encode([
                'success' => true,
                'data' => $cachedData
            ]);
            exit;
        }

        // Jika belum ada di Redis, ambil dari setting lalu simpan ke Redis
        $data = ['password' => $setting['fax']];
        $redis->set($key, json_encode($data));
        $redis->expire($key, 86400); // 1 hari

        echo json_encode([
            'success' => true,
            'data' => $data
        ]);
    } else {
        echo json_encode([
            'success' => false,
            'message' => 'Data fax tidak ditemukan.'
        ]);exit;
    }
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Akses ditolak. Hanya untuk aplikasi Exambro.'
    ]);exit;
}
