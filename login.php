<?php
require("config/config.login_siswa.php");
require("config/config.candy2.php");

if ($loginSistem == 2) {
    $headers = getallheaders();
    // Ambil User Agent
    $userAgent = isset($headers['User-Agent']) ? $headers['User-Agent'] : '';

    // Ambil secret dari header Authorization (format: Bearer <token>)
    $authHeader = isset($headers['Authorization']) ? $headers['Authorization'] : null;
    $secretFromHeader = null;

    if ($authHeader && preg_match('/Bearer\s+(.*)$/i', $authHeader, $matches)) {
        $secretFromHeader = trim($matches[1]);
    }
    
    // Cek User-Agent dan Secret
    if (strpos($userAgent, 'Exambro') !== false && $secretFromHeader === $secretKey) {
        include "login_web.php";
    } else {
        include "login_error.php";
    }

} else if ($loginSistem == 1) {
    include "login_web.php";
} else {
    include "login_error.php";
}
