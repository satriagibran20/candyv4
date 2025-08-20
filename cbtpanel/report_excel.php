<?php
include("core/c_admin.php");
require("../config/config.function.php");
require("../config/functions.crud.php");
require("../config/dis.php");
(isset($_SESSION['id_pengawas'])) ? $id_pengawas = $_SESSION['id_pengawas'] : $id_pengawas = 0;
($id_pengawas == 0) ? header('location:login.php') : null;
echo "<style> .str{ mso-number-format:\@; } </style>";

if ($token == $token1) {
	//digunakan mengganti tujuan nama tabel pada database
	$tabel = 'nilai_pindah';

	$id_ujian = $_GET['m'];
	if (empty($_GET['kls'])) {
		$kelas2 = null;
	} else {
		$kelas2 = $_GET['kls'];
	}
	if (empty($_GET['jrs'])) {
		$jrs2 = null;
	} else {
		$jrs2 = $_GET['jrs'];
	}


	$pengawas = fetch($koneksi, 'pengawas', array('id_pengawas' => $id_pengawas));
	$mapel = fetch($koneksi, 'ujian', array('id_ujian' => $id_ujian));
	$id_mapel = $mapel['id_mapel'];
	if (date('m') >= 7 and date('m') <= 12) {
		$ajaran = date('Y') . "/" . (date('Y') + 1);
	} elseif (date('m') >= 1 and date('m') <= 6) {
		$ajaran = (date('Y') - 1) . "/" . date('Y');
	}
	$file = "NILAI_" . $mapel['tgl_ujian'] . "_" . $mapel['nama'];
	$file = str_replace(" ", "-", $file);
	$file = str_replace(":", "", $file);
	header("Content-type: application/octet-stream");
	header("Pragma: no-cache");
	header("Expires: 0");
	header("Content-Disposition: attachment; filename=" . $file . ".xls");


	function getSoalDanAmbilJawabanKeArray($koneksi, $jawabanSiswa, $id_mapel) {
    $readsoal_result = mysqli_query($koneksi, "SELECT soal.id_soal, soal.nomor, soal.jenis, soal.jawaban FROM soal WHERE soal.id_mapel='$id_mapel' AND soal.jenis IN (1,3,4) ORDER BY soal.nomor");
    if (!$readsoal_result) {
        return [];
    }

    // Deserialize jawaban siswa dengan pengecekan
    $jawabanArray = @unserialize($jawabanSiswa);
    if ($jawabanArray === false && $jawabanSiswa !== 'b:0;') {
        $jawabanArray = [];
    }

    $resultArray = [];

    // Loop melalui hasil query
    while ($row = mysqli_fetch_assoc($readsoal_result)) {
        $id_soal = $row['id_soal'];
        $nomor = $row['nomor'];
				
        // Ambil jawaban siswa, pastikan tidak null jika ada
        $jawabanSiswa = isset($jawabanArray[$id_soal]) ? $jawabanArray[$id_soal] : "";
			

        $hasil = null; // Default null jika jawaban tidak ada atau salah

        if ($row['jenis'] == 4) { // Jika soal bertipe 4 (multi jawaban)
            if (!empty($jawabanSiswa)) {
                $jawabanSiswaArray = @unserialize($jawabanSiswa);
                if ($jawabanSiswaArray === false) {
                    $jawabanSiswaArray = is_array($jawabanSiswa) ? $jawabanSiswa : [];
                }

                if (is_array($jawabanSiswaArray)) {
                    sort($jawabanSiswaArray);
                }

                $jawabanSoalArray = explode(",", $row['jawaban']);
                array_walk($jawabanSoalArray, 'trim');
                sort($jawabanSoalArray);

                if ($jawabanSiswaArray === $jawabanSoalArray) {
                    $hasil = 1;
                } else {
                    $hasil = 0;
                }
                $jawabanSiswa = !empty($jawabanSiswaArray) ? implode(", ", $jawabanSiswaArray) : "";
            }
        } else { // Untuk soal jenis lainnya
            if (!empty($jawabanSiswa)) {
                if ($row['jawaban'] == $jawabanSiswa) {
                    $hasil = 1;
                } else {
                    $hasil = 0;
                }
            }
						
        }

        $resultArray[$nomor] = [
            'hasil' => $hasil,
            'jawabanSiswa' => ($jawabanSiswa === null || $jawabanSiswa === false) ? "" : $jawabanSiswa, // Pastikan tidak null
        ];
				
    }
	
    return $resultArray;
}


?>


	<style type="text/css">
		.center {
			text-align: center;
		}
	</style>
	<table border='0'>
		<tr>
			<td colspan='3'>
				Mata Pelajaran
			</td>
			<td style='vertical-align:middle; text-align:center;'>:</td>
			<td colspan='3'><?= $mapel['nama'] ?></td>
		</tr>
		<tr>
			<td colspan='3'>
				Tanggal Ujian
			</td>
			<td style='vertical-align:middle; text-align:center;'>:</td>
			<td colspan='3'>
				<?= buat_tanggal('D, d M Y - H:i', $mapel['tgl_ujian']) ?>
			</td>
		</tr>
		<tr>
			<td colspan='3'>Jumlah Soal</td>
			<td style='vertical-align:middle; text-align:center;'>:</td>
			<td style='vertical-align:middle; text-align:left;' colspan='3'><?= $mapel['jml_soal'] ?></td>
		</tr>
		<!-- <tr>
			<td colspan='2'>
				Kelas
			</td>
			<td style='vertical-align:middle; text-align:center;'>
			:</td>
			<td colspan='2'>$id_kelas</td>
		</tr> -->
	</table><br />

	<table border='1'>
		<tr style="background-color: #b9b7b7;">
			<td rowspan='3' align='center'>No.</td>
			<td rowspan='3' align='center'>No. Peserta</td>
			<td rowspan='3' align='center'>Nama</td>
			<td rowspan='3' align='center'>Kelas</td>
			<td rowspan='3' align='center'>Lama Ujian</td>
			<td rowspan='3' align='center'>Benar</td>
			<td rowspan='3' align='center'>Salah</td>
			<td rowspan='3' align='center'>Nilai PG</td>
			<td rowspan='3' align='center'>Nilai Essai</td>
			<td rowspan='3' align='center'>Nilai / Skor</td>
			<td rowspan='3' align='center'>KKM</td>
			<td rowspan='3' align='center'>STATUS</td>
			<td colspan='<?= $mapel['jml_soal'] ?>' class="center">Kunci Jawaban</td>
		</tr>
		<tr>
			<?php
			for ($num = 1; $num <= $mapel['jml_soal']; $num++) {
				$soal = fetch($koneksi, 'soal', array('id_mapel' => $id_mapel, 'nomor' => $num));
			?>
				<td style="background-color: yellow">
					<?= $num . '.' . $soal['jawaban']
					?></td> <!-- no urutl soal -->
			<?php } ?>
		</tr>
		<tr>
			<td colspan='<?= $mapel['jml_soal'] ?>' class="center" style="background-color: orange">Jawaban Siswa</td>
		</tr>
		<?php
		if ($kelas2 != null and $id_ujian != "") {
			$where = " where id_kelas='" . $kelas2 . "' and b.id_ujian='" . $id_ujian . "'";
		} elseif ($jrs2 != null and $id_ujian != "") {
			$where = " where idpk='" . $jrs2 . "' and b.id_ujian='" . $id_ujian . "'";
		} else {
			$where = " where b.id_ujian='" . $id_ujian . "'";
		}

		$siswaQ = mysqli_query($koneksi, "SELECT * FROM siswa a join $tabel b ON a.id_siswa=b.id_siswa " . $where . " ORDER BY id_kelas ASC");
		$betul = array();
		$salah = array();
		while ($siswa = mysqli_fetch_array($siswaQ)) {
			$no++;
			$benar = $salah = 0;
			$skor = $lama = '-';
			$selisih = 0;
			$idSiswa = $siswa['id_siswa'];
			$nilai = fetch($koneksi, $tabel, array('id_mapel' => $id_mapel, 'id_siswa' => $idSiswa));
			if ($nilai['ujian_mulai'] <> '' and $nilai['ujian_selesai'] <> '') {
				$selisih = strtotime($nilai['ujian_selesai']) - strtotime($nilai['ujian_mulai']);
			}
			$total = number_format($nilai['skor'] + $nilai['nilai_esai'], 2, '.', '');
		?>
			<tr>
				<td><?= $no ?></td>
				<td><?= $siswa['no_peserta'] ?></td>
				<td><?= $siswa['nama'] ?></td>
				<td><?= $siswa['id_kelas'] ?></td>
				<td><?= lamaujian($selisih) ?></td>
				<td><?= $nilai['jml_benar'] ?></td>
				<td><?= $nilai['jml_salah'] ?></td>
				<td class='str'><?= $nilai['skor'] ?></td>
				<td class='str'><?= $nilai['nilai_esai'] ?></td>
				<td class='str'><?= $total ?></td>
				<td class='str'><?= $mapel['kkm'] ?></td>
				<td class='str'>
					<?php
					if ($mapel['kkm'] == 0) {
						if ($total > 0) {
								echo "Tuntas";
						} else {
								echo "Belum Tercapai";
						}
					} else {
							if ($total >= $mapel['kkm']) {
									echo "Tuntas";
							} else {
									echo "Belum Tercapai";
							}
					}
					?></td>
				<?php

				$readjawaban_result = mysqli_query($koneksi, "SELECT jawaban FROM nilai_pindah WHERE id_siswa='$idSiswa' AND id_ujian='$id_ujian'");
				// Cek apakah query berhasil
				if ($readjawaban_result) {
					// Ambil data jawaban
					$row = mysqli_fetch_assoc($readjawaban_result);
					$jawabanSerialized = $row['jawaban']; // Data jawaban dalam bentuk serialized
					
					$arrayHasil = getSoalDanAmbilJawabanKeArray($koneksi,$jawabanSerialized,$id_mapel);
					
					foreach($arrayHasil as $key=>$val){	
						$nomor = $key;
					// Membandingkan jawaban soal dan jawaban siswa
					if ($val['jawabanSiswa'] !== null) {
						if ($val['hasil'] == 1) {
							$status = $val['jawabanSiswa'];
							$warna = '#00FF00';
						} else {
							$status = $val['jawabanSiswa'];
							$warna = '#FF0000';
						}
					} else {
						$status = ' ';
						$warna = '#FFFFFF';
						$jawaban_siswa = '-';
					}
					// Tampilkan hasil perbandingan di dalam cell tabel
					echo "<td style='background:$warna;'>$nomor.$status</td>";
					}
				}

				mysqli_free_result($readjawaban_result);
				?>


			</tr>

		<?php } ?>

	</table>
<?php } else {
	jump("$homeurl");
	exit;
} ?>