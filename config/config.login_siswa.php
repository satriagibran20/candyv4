<?php
error_reporting(0);

session_cache_expire(0);
session_cache_limiter(0);
session_start();
set_time_limit(0);

(isset($_SESSION['id_user'])) ? $id_user = $_SESSION['id_user'] : $id_user = 0;

include 'setting_url.php';


//setting up one redis-----------------------------------------
require "vendor/autoload.php";

use RedisClient\RedisClient;
//setting up one redis-----------------------------------------

class Login extends Db
{

  public $redis;


  function RedisKoneksi()
  {

    return $this->redis   = new RedisClient();
  }
  function WaktuLamaCache()
  {
    return 604800; //dalam detik
    //604800; 1 minggu 
    //1 jam 3600
    // 30 menit = 1800
    //10 menit=600
  }
  function getDataRedis($key, $sql)
  {
    //get data sql query ke data redis jiak server aktif
    //jika tidak aktif maka mengembalikan data sql query 
    try { //jika tidak errir redus
      if ($this->RedisKoneksi()->exists($key)) {
        $array = json_decode($this->RedisKoneksi()->get($key));
        return $array; //get data redis jika ada
      } else {
        $log = $this->con->query($sql) or die($this->con->error);
        foreach ($log as $value) {
          $array[] = $value;
        }
        $data_json = json_encode($array);
        $this->RedisKoneksi()->set($key, $data_json);
        $this->RedisKoneksi()->expire($key, $this->WaktuLamaCache());
        return json_decode($data_json);
        //get data dan buat cache redis
      }
    } catch (Exception $e) {
      $log = $this->con->query($sql) or die($this->con->error);
      foreach ($log as $value) {
        $array[] = $value;
      }
      $data_json = json_encode($array);
      return json_decode($data_json);
      //get data kerna Server Cache Redis Tidak Aktif
    }
  }


  function KodeSekolah()
  {
    // $sql = "SELECT kode_sekolah FROM setting";
    // $log = $this->con->query($sql) or die($this->con->error);
    // $setting = mysqli_fetch_array($log);
    // return $setting['kode_sekolah'];
    $sql = "SELECT kode_sekolah FROM setting";
    $log = $this->getDataRedis('kodesekolah' . $this->kode_redis, $sql);
    return $log[0]->kode_sekolah;
  }

  function insert($table, $data = null)
  {
    $command = 'INSERT INTO ' . $table;
    $field = $value = null;
    foreach ($data as $f => $v) {
      $field  .= ',' . $f;
      $value  .= ", '" . $v . "'";
    }
    $command .= ' (' . substr($field, 1) . ')';
    $command .= ' VALUES(' . substr($value, 1) . ')';
    //$exec = mysqli_query($koneksi, $command);
    $exec = $this->con->query($command) or die($this->con->error);
    ($exec) ? $status = 1 : $status = 0;
    return $status;
  }
  

  function rowcount($table, $where = null)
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
    $sql = $this->con->query($command) or die($this->con->error);
    $exec = mysqli_num_rows($sql);
    return $exec;
  }

function fetch($table, $where = null)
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
    $sql = $this->con->query($command) or die($this->con->error);
    $exec = mysqli_fetch_array($sql);
    return $exec;
  }

  function cekLogin($username, $password)
  {

    $query = $this->getDataRedis('setting' . $this->KodeSekolah(), "SELECT * FROM setting ");

    $token_bot = $this->getDataRedis('token_bot' . $this->KodeSekolah(), "SELECT * FROM bot_telegram");

    $sql = "SELECT * FROM siswa";
    $log = $this->getDataRedis('login' . $this->KodeSekolah(), $sql);

    // Jika tidak ada hasil, kembalikan pesan error
    if (empty($log)) {
      http_response_code(403);
      echo json_encode(['status' => 'error', 'message' => 'Username atau password salah']);
      exit;
    }

    // Iterasi data siswa
    foreach ($log as $val) {
      
      // Gunakan password_verify jika password disimpan sebagai hash
      if(htmlspecialchars($password) == $val->password AND $val->username == htmlspecialchars($username)){
       
        // Set session user
        $_SESSION['id_siswa']           = $val->id_siswa;
        $_SESSION['nama_depan']         = $val->firt_nama;
        $_SESSION['full_nama']          = $val->nama;
        $_SESSION['agama']              = $val->agama;
        $_SESSION['id_kelas']           = $val->id_kelas;
        $_SESSION['id_jrs']             = $val->idpk;
        $_SESSION['token_bot_telegram'] = $token_bot[0]->botToken ?? '';
        $_SESSION['nama_sekolah']       = $query[0]->sekolah ?? '';

        // Log aktivitas login
        $data = [
          'id_siswa'  => $val->id_siswa,
          'type'      => 'login',
          'text'      => 'masuk',
          'date'      => date('Y-m-d H:i:s'),
        ];
        $this->insert('log', $data);

        // Jika catat login diaktifkan, insert ke tabel login
        if (!empty($query[0]->catat_login) && in_array($query[0]->catat_login, [1, 2])) {
          $this->insert('login', ['id_siswa' => $val->id_siswa]);
        }
        http_response_code(200);
        echo json_encode(['status' => 'success', 'message' => 'Login berhasil']);
        exit;
      }
    }

    // Jika tidak ada password yang cocok, kembalikan pesan error
    http_response_code(403);
    echo json_encode(['status' => 'error', 'message' => 'Username atau password salah']);
    exit;
  }

  //cache tabel setting 
  function CacheSetting()
  {
    $sql = "SELECT * FROM setting WHERE id_setting='1'";
    $log = $this->con->query($sql) or die($this->con->error);
    return $log;
  }

  // proses mulai ujian persiapan soal dan data ujian siswa pada aturan.php
  function getUjian($idujian)
  {
    // Pastikan idujian adalah angka untuk menghindari SQL Injection
    $idujian = intval($idujian);
    $key = "ujian" . $this->KodeSekolah().$idujian;
    if ($this->RedisKoneksi()->exists($key)) {
      $array = json_decode($this->RedisKoneksi()->get($key));
      return $array;
    } else {
      $sql = "SELECT * FROM ujian WHERE id_ujian=?";
      $stmt = $this->con->prepare($sql);
      if (!$stmt) {
        die("Query Error: " . $this->con->error);
      }
      $stmt->bind_param("i", $idujian);
      $stmt->execute();
      $result = $stmt->get_result();
      // Cek apakah ada hasil
      if ($result->num_rows > 0) {
        $data = $result->fetch_assoc();
      } else {
        $data = null;
      }
      $stmt->close();
      $data_json = json_encode($data);
      $this->RedisKoneksi()->set($key, $data_json);
      $this->RedisKoneksi()->expire($key, $this->WaktuLamaCache());

      return json_decode($data_json);
    }
  }

  function getBankSoal($idmapel){
    
    $idd = intval($idmapel);
    $key = "bank_soal" . $this->KodeSekolah().$idd;
    if ($this->RedisKoneksi()->exists($key)) {
      $array = json_decode($this->RedisKoneksi()->get($key));
      return $array;
    } else {
      $sql = "SELECT * FROM mapel WHERE id_mapel={$idd}";
      $result = $this->con->query($sql);
      if (!$result) {
          die("Query Error: " . $this->con->error);
      }
      // Cek apakah ada hasil
      if ($result->num_rows > 0) {
          $data = $result->fetch_assoc();
      } else {
          $data = null;
      }
  
      $data_json = json_encode($data);
      $this->RedisKoneksi()->set($key, $data_json);
      $this->RedisKoneksi()->expire($key, $this->WaktuLamaCache());

      return json_decode($data_json);
    }
  }

  function getSoalByIdMapel($idmapel, $where,$keyTamabahan) {
      $idd = intval($idmapel);
      $key = "soal_ujian" . $this->KodeSekolah().$idd.$keyTamabahan;
      if ($this->RedisKoneksi()->exists($key)) {
        $array = json_decode($this->RedisKoneksi()->get($key));
        return $array;
      } else {
      // Pastikan jenis di-set dan merupakan array
      $jenisList = isset($where['jenis']) ? $where['jenis'] : [];

      // Buat query dasar
      $sql = "SELECT id_soal FROM soal WHERE id_mapel = {$idd}";

      // Tambahkan filter jenis jika ada
      if (!empty($jenisList)) {
          $jenisStr = implode(',', array_map('intval', $jenisList));
          $sql .= " AND jenis IN ({$jenisStr})";
      }

      // Eksekusi query
      $result = $this->con->query($sql);
      if (!$result) {
          die("Query Error: " . $this->con->error);
      }

      // Ambil semua hasil dalam bentuk array
      if ($result->num_rows > 0) {
        $data = $result->fetch_all(MYSQLI_ASSOC);
      } else {
          $data = null;
      }
      $data_json = json_encode($data);
      $this->RedisKoneksi()->set($key, $data_json);
      $this->RedisKoneksi()->expire($key, $this->WaktuLamaCache());

      return json_decode($data_json);
    }
   
  }
  function getPengawas($idPengawas)
  {
    // Pastikan idujian adalah angka untuk menghindari SQL Injection
    $idujian = intval($idPengawas);
    $key = "pengawas".$this->KodeSekolah(). $idPengawas;
    if ($this->RedisKoneksi()->exists($key)) {
      $array = json_decode($this->RedisKoneksi()->get($key));
      return $array;
    } else {
      $sql = "SELECT nama FROM pengawas WHERE id_pengawas=?";
      $stmt = $this->con->prepare($sql);
      if (!$stmt) {
        die("Query Error: " . $this->con->error);
      }
      $stmt->bind_param("i", $idujian);
      $stmt->execute();
      $result = $stmt->get_result();
      // Cek apakah ada hasil
      if ($result->num_rows > 0) {
        $data = $result->fetch_assoc();
      } else {
        $data = null;
      }
      $stmt->close();
      $data_json = json_encode($data);
      $this->RedisKoneksi()->set($key, $data_json);
      $this->RedisKoneksi()->expire($key, $this->WaktuLamaCache());

      return json_decode($data_json);
    }
  }
   function update($table,$data=null,$where=null) {
        $command = 'UPDATE '.$table.' SET ';
        $field = $value = null;
        foreach($data as $f => $v) {
            $field	.= ",".$f."='".$v."'";
        }
        $command .= substr($field,1);
        if($where!=null) {
          foreach($where as $f => $v) {
            $value .= "#".$f."='".$v."'";
          }
          $command .= ' WHERE '.substr($value,1);
          $command = str_replace('#',' AND ',$command);
        }
        $exec = $this->con->query($command) or die($this->con->error);
        ($exec) ? $status = 1 : $status = 0;
        return $status;
        
    }
 

}
