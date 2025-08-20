
<?php
require("config/config.login_siswa.php");
require("config/config.function.php");
require("config/functions.crud.php");
if(!isset($_SESSION['id_siswa'])){
  header('location:logout.php');
}else{
$dbquery = new Login();
$ac = $_POST['idm'];
$id_siswa = $_POST['ids'];
$query = $dbquery->getUjian($ac);
$idmapel = $query->id_mapel;

if($query->status_reset==1){ $reset=1; } //jika status reset di ujian aktif
else{ $reset=0; }
$where =[
  'id_siswa'=>$id_siswa,
  "id_ujian"=>$ac,
  "id_mapel"=>$idmapel
];
if ($query->token == 1) :
  $token = $_POST['token'];
  $tokencek = $dbquery->fetch('token');
 
  if ($token == $tokencek['token']) :
    $nilaix = $dbquery->fetch('nilai',$where);
    if ($nilaix <> 0) :
      if ($nilaix['ujian_selesai'] == '') :
        include_once("aturanlanjut.php");
        jump("$homeurl/testongoing/$ac/$id_siswa");
      endif;
    else :
      include_once("aturan.php");
      jump("$homeurl/testongoing/$ac/$id_siswa");
    endif;
  else :
    echo "Kode Token Salah";
  endif;
else :
  $nilaix = $dbquery->fetch('nilai',$where);
  if ($nilaix <> 0) {
    if ($nilaix['ujian_selesai'] == '') :
      include_once("aturanlanjut.php");
      jump("$homeurl/testongoing/$ac/$id_siswa");
    endif;
  } else {
    include_once("aturan.php");
    jump("$homeurl/testongoing/$ac/$id_siswa");
  }
endif;
}
?>
