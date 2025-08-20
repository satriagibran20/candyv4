/*
SQLyog Ultimate v13.1.1 (64 bit)
MySQL - 10.6.19-MariaDB : Database - candy_redis
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`candy_redis` /*!40100 DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci */;

USE `candy_redis`;

/*Table structure for table `absensi` */

DROP TABLE IF EXISTS `absensi`;

CREATE TABLE `absensi` (
  `absId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id absen',
  `absIdSiswa` int(11) DEFAULT NULL COMMENT 'id siswa',
  `absIdKelas` int(11) DEFAULT NULL COMMENT 'id kelas',
  `absTgl` date DEFAULT NULL COMMENT 'tanggal absen',
  `absJamIn` time DEFAULT NULL COMMENT 'jam masuk',
  `absJamOut` time DEFAULT NULL COMMENT 'jam keluar',
  `absStatus` varchar(5) DEFAULT NULL COMMENT 'H,T,S,I,B',
  `absJenis` int(1) DEFAULT 1,
  `absFoto` varchar(255) DEFAULT NULL,
  `absUrlFoto` varchar(255) DEFAULT NULL,
  `absCreated` timestamp NULL DEFAULT current_timestamp(),
  `absKeterangan` text DEFAULT NULL COMMENT 'Keterangan',
  `absKeterangan2` text DEFAULT NULL,
  PRIMARY KEY (`absId`),
  KEY `absIdSiswa` (`absIdSiswa`),
  KEY `absIdKelas` (`absIdKelas`),
  CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`absIdSiswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_ibfk_2` FOREIGN KEY (`absIdKelas`) REFERENCES `kelas` (`idkls`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=126 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `absensi` */

/*Table structure for table `absensi_mapel` */

DROP TABLE IF EXISTS `absensi_mapel`;

CREATE TABLE `absensi_mapel` (
  `amId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id absen mapel',
  `amKode` varchar(10) DEFAULT NULL,
  `amKelas` int(11) DEFAULT NULL COMMENT 'id kelas',
  `amIdMapel` int(11) DEFAULT NULL COMMENT 'id mapel',
  `amIdGuru` int(11) DEFAULT NULL COMMENT 'id guru',
  `amNamaMapel` varchar(100) DEFAULT NULL COMMENT 'nama mapel',
  `amSlag` varchar(100) DEFAULT NULL,
  `amJamMulai` time DEFAULT NULL,
  `amJamAkhir` time DEFAULT NULL,
  `amHari` varchar(25) DEFAULT NULL,
  `amStatus` int(1) DEFAULT 1,
  PRIMARY KEY (`amId`),
  KEY `absensi_mapel_ibfk_1` (`amIdGuru`),
  KEY `absensi_mapel_ibfk_3` (`amKelas`),
  KEY `amIdMapel` (`amIdMapel`),
  CONSTRAINT `absensi_mapel_ibfk_1` FOREIGN KEY (`amIdGuru`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_mapel_ibfk_3` FOREIGN KEY (`amKelas`) REFERENCES `kelas` (`idkls`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_mapel_ibfk_4` FOREIGN KEY (`amIdMapel`) REFERENCES `mata_pelajaran` (`idmapel`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `absensi_mapel` */

/*Table structure for table `absensi_mapel_anggota` */

DROP TABLE IF EXISTS `absensi_mapel_anggota`;

CREATE TABLE `absensi_mapel_anggota` (
  `amaId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id absen anggota mapel',
  `amaIdAbsenMapel` int(11) DEFAULT NULL COMMENT 'id absen mapel',
  `amaIdSiswa` int(11) DEFAULT NULL COMMENT 'id siswa',
  `amaIdKelas` int(11) DEFAULT NULL COMMENT 'id kelas',
  `amaIdMapel` int(11) DEFAULT NULL COMMENT 'id mapel',
  `amaTgl` date DEFAULT NULL,
  `amaJamIn` time DEFAULT NULL,
  `amaStatus` varchar(5) DEFAULT NULL,
  `amaUrlFoto` varchar(255) DEFAULT NULL,
  `amaFoto` varchar(255) DEFAULT NULL,
  `amaCreated` timestamp NULL DEFAULT current_timestamp(),
  `amaKeterangan` text DEFAULT NULL COMMENT 'keterangan izin',
  PRIMARY KEY (`amaId`),
  KEY `absensi_mapel_anggota_ibfk_1` (`amaIdAbsenMapel`),
  KEY `absensi_mapel_anggota_ibfk_2` (`amaIdSiswa`),
  KEY `absensi_mapel_anggota_ibfk_3` (`amaIdKelas`),
  KEY `absensi_mapel_anggota_ibfk_4` (`amaIdMapel`),
  CONSTRAINT `absensi_mapel_anggota_ibfk_1` FOREIGN KEY (`amaIdAbsenMapel`) REFERENCES `absensi_mapel` (`amId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_mapel_anggota_ibfk_2` FOREIGN KEY (`amaIdSiswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_mapel_anggota_ibfk_3` FOREIGN KEY (`amaIdKelas`) REFERENCES `kelas` (`idkls`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `absensi_mapel_anggota_ibfk_4` FOREIGN KEY (`amaIdMapel`) REFERENCES `mata_pelajaran` (`idmapel`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `absensi_mapel_anggota` */

/*Table structure for table `berita` */

DROP TABLE IF EXISTS `berita`;

CREATE TABLE `berita` (
  `id_berita` int(10) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(10) NOT NULL,
  `sesi` varchar(10) NOT NULL,
  `ruang` varchar(20) NOT NULL,
  `jenis` varchar(30) NOT NULL,
  `ikut` varchar(10) DEFAULT NULL,
  `susulan` varchar(10) DEFAULT NULL,
  `no_susulan` text DEFAULT NULL,
  `mulai` varchar(10) DEFAULT NULL,
  `selesai` varchar(10) DEFAULT NULL,
  `nama_proktor` varchar(50) DEFAULT NULL,
  `nip_proktor` varchar(50) DEFAULT NULL,
  `nama_pengawas` varchar(50) DEFAULT NULL,
  `nip_pengawas` varchar(50) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `tgl_ujian` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_berita`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `berita` */

insert  into `berita`(`id_berita`,`id_mapel`,`sesi`,`ruang`,`jenis`,`ikut`,`susulan`,`no_susulan`,`mulai`,`selesai`,`nama_proktor`,`nip_proktor`,`nama_pengawas`,`nip_pengawas`,`catatan`,`tgl_ujian`) values 
(1,6,'1','R1','US','12','10','N;','10:00','11:00','PROKTOR','-','PENGAWAS','-','oke siasp','2023-03-27');

/*Table structure for table `bot_telegram` */

DROP TABLE IF EXISTS `bot_telegram`;

CREATE TABLE `bot_telegram` (
  `botId` int(11) NOT NULL AUTO_INCREMENT,
  `botNama` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `botKode` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `botToken` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `botChatId` varchar(255) DEFAULT NULL,
  `botCreated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `botActive` int(1) DEFAULT 1,
  `botSendAbsenMapel` int(1) DEFAULT 1 COMMENT 'Send Absen Mapel',
  `botSendAbsenSekolah` int(1) DEFAULT 1 COMMENT 'Send Absen Sekolah',
  `botSendTugas` int(1) DEFAULT 1 COMMENT 'Send Absne Tugas',
  PRIMARY KEY (`botId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `bot_telegram` */

insert  into `bot_telegram`(`botId`,`botNama`,`botKode`,`botToken`,`botChatId`,`botCreated_at`,`botActive`,`botSendAbsenMapel`,`botSendAbsenSekolah`,`botSendTugas`) values 
(1,'BUDUT',NULL,'1317773341:AAEpnmoIAoX7FS14d2UsspgnGR-tIgWXbxY','-415714734','2020-08-12 00:38:16',1,1,1,1);

/*Table structure for table `file_pendukung` */

DROP TABLE IF EXISTS `file_pendukung`;

CREATE TABLE `file_pendukung` (
  `id_file` int(11) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(11) DEFAULT 0,
  `nama_file` varchar(50) DEFAULT NULL,
  `status_file` int(1) DEFAULT NULL,
  PRIMARY KEY (`id_file`)
) ENGINE=InnoDB AUTO_INCREMENT=238 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `file_pendukung` */

insert  into `file_pendukung`(`id_file`,`id_mapel`,`nama_file`,`status_file`) values 
(236,41,'17393683611.png',NULL),
(237,41,'17393683612.png',NULL);

/*Table structure for table `file_sola_word` */

DROP TABLE IF EXISTS `file_sola_word`;

CREATE TABLE `file_sola_word` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(11) NOT NULL COMMENT 'i bank soal',
  `id_pengawas` int(11) DEFAULT NULL COMMENT 'id pengawas / guru',
  `nama_mapel` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_mapel` (`id_mapel`),
  KEY `id_pengawas` (`id_pengawas`),
  CONSTRAINT `file_sola_word_ibfk_1` FOREIGN KEY (`id_mapel`) REFERENCES `mapel` (`id_mapel`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `file_sola_word_ibfk_2` FOREIGN KEY (`id_pengawas`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `file_sola_word` */

insert  into `file_sola_word`(`id`,`id_mapel`,`id_pengawas`,`nama_mapel`,`nama`,`date`) values 
(10,41,262,'MTK','backup_1739368361_sola_candy_redis.docx','2025-02-12 20:52:41');

/*Table structure for table `jam_skl` */

DROP TABLE IF EXISTS `jam_skl`;

CREATE TABLE `jam_skl` (
  `jmId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id jam sekolah',
  `jamIn` time DEFAULT NULL COMMENT 'jam masuk',
  `jamOut` time DEFAULT NULL COMMENT 'jam pulang',
  `jamOutJumat` time DEFAULT NULL COMMENT 'jam pulang jumat',
  `jamAlpah` time DEFAULT NULL COMMENT 'jam alpha',
  `jamTerlambat` time DEFAULT NULL COMMENT 'jam terlambat',
  PRIMARY KEY (`jmId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `jam_skl` */

insert  into `jam_skl`(`jmId`,`jamIn`,`jamOut`,`jamOutJumat`,`jamAlpah`,`jamTerlambat`) values 
(1,'06:00:00','10:00:00','11:00:00','00:00:00','07:00:00');

/*Table structure for table `jawaban` */

DROP TABLE IF EXISTS `jawaban`;

CREATE TABLE `jawaban` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_soal` int(11) NOT NULL,
  `id_ujian` int(11) NOT NULL,
  `jawaban` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jawabx` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jenis` int(1) NOT NULL,
  `esai` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai` int(5) NOT NULL DEFAULT 0,
  `ragu` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_jawaban`),
  KEY `id_siswa` (`id_siswa`,`id_mapel`,`id_soal`,`id_ujian`),
  KEY `id_mapel` (`id_mapel`),
  KEY `id_soal` (`id_soal`),
  KEY `id_ujian` (`id_ujian`),
  CONSTRAINT `jawaban_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `jawaban_ibfk_2` FOREIGN KEY (`id_mapel`) REFERENCES `mapel` (`id_mapel`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `jawaban_ibfk_3` FOREIGN KEY (`id_soal`) REFERENCES `soal` (`id_soal`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `jawaban_ibfk_4` FOREIGN KEY (`id_ujian`) REFERENCES `ujian` (`id_ujian`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=455 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `jawaban` */

/*Table structure for table `jawaban_copy` */

DROP TABLE IF EXISTS `jawaban_copy`;

CREATE TABLE `jawaban_copy` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_soal` int(11) NOT NULL,
  `id_ujian` int(11) NOT NULL,
  `jawaban` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jawabx` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jenis` int(1) NOT NULL,
  `esai` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai` int(5) NOT NULL DEFAULT 0,
  `ragu` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_jawaban`)
) ENGINE=InnoDB AUTO_INCREMENT=329 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `jawaban_copy` */

/*Table structure for table `jawaban_tugas` */

DROP TABLE IF EXISTS `jawaban_tugas`;

CREATE TABLE `jawaban_tugas` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) DEFAULT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `id_tugas` int(11) DEFAULT NULL,
  `jawaban` longblob DEFAULT NULL,
  `file` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `tgl_dikerjakan` datetime DEFAULT NULL,
  `tgl_update` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `nilai` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `catatanGuru` text DEFAULT NULL,
  PRIMARY KEY (`id_jawaban`),
  KEY `id_tugas` (`id_tugas`),
  KEY `id_siswa` (`id_siswa`),
  KEY `id_guru` (`id_guru`),
  CONSTRAINT `jawaban_tugas_ibfk_1` FOREIGN KEY (`id_tugas`) REFERENCES `tugas` (`id_tugas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `jawaban_tugas_ibfk_2` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `jawaban_tugas_ibfk_3` FOREIGN KEY (`id_guru`) REFERENCES `pengawas` (`id_pengawas`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `jawaban_tugas` */

/*Table structure for table `jenis` */

DROP TABLE IF EXISTS `jenis`;

CREATE TABLE `jenis` (
  `id_jenis` varchar(30) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_jenis`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `jenis` */

insert  into `jenis`(`id_jenis`,`nama`,`status`) values 
('US','Ujian Sekolah','aktif');

/*Table structure for table `jurusan` */

DROP TABLE IF EXISTS `jurusan`;

CREATE TABLE `jurusan` (
  `jurusan_id` varchar(25) NOT NULL,
  `nama_jurusan_sp` varchar(100) DEFAULT NULL,
  `kurikulum` varchar(120) DEFAULT NULL,
  `jurusan_sp_id` varchar(50) DEFAULT NULL,
  `kurikulum_id` varchar(20) DEFAULT NULL,
  `sekolah_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`jurusan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `jurusan` */

/*Table structure for table `kelas` */

DROP TABLE IF EXISTS `kelas`;

CREATE TABLE `kelas` (
  `idkls` int(11) NOT NULL AUTO_INCREMENT,
  `id_kelas` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nama` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_level` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_pk` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`idkls`),
  UNIQUE KEY `id_kelas` (`id_kelas`),
  KEY `id_level` (`id_level`),
  KEY `id_pk` (`id_pk`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `kelas` */

insert  into `kelas`(`idkls`,`id_kelas`,`nama`,`id_level`,`id_pk`) values 
(1,'X-TKRO1','X-TKRO1','X','TKRO'),
(2,'X-TKRO2','X-TKRO2','X','TKRO'),
(3,'X-TKRO3','X-TKRO3','X','TKRO'),
(4,'X-TKJ1','X-TKJ1','X','TKJ'),
(5,'X-TKJ2','X-TKJ2','X','TKJ'),
(6,'X-TKJ3','X-TKJ3','X','TKJ'),
(7,'X-ATPH','X-ATPH','X','ATPH'),
(8,'X-AKL1','X-AKL1','X','AKL'),
(9,'X-AKL2','X-AKL2','X','AKL'),
(10,'X-DKV','X-DKV','X','DKV'),
(11,'XI-TKRO1','XI-TKRO1','XI','TKRO'),
(12,'XI-TKJ1','XI-TKJ1','XI','TKJ'),
(13,'XI-TKJ2','XI-TKJ2','XI','TKJ'),
(14,'XI-TKJ3','XI-TKJ3','XI','TKJ'),
(15,'XI-ATPH','XI-ATPH','XI','ATPH'),
(16,'XI-AKL1','XI-AKL1','XI','AKL'),
(17,'XI-AKL2','XI-AKL2','XI','AKL'),
(18,'XI-DKV','XI-DKV','XI','DKV'),
(19,'XII-TKRO1','XII-TKRO1','XII','TKRO'),
(20,'XII-TKRO2','XII-TKRO2','XII','TKRO'),
(21,'XII-TKJ1','XII-TKJ1','XII','TKJ'),
(22,'XII-TKJ2','XII-TKJ2','XII','TKJ'),
(23,'XII-TKJ3','XII-TKJ3','XII','TKJ'),
(24,'XII-ATPH','XII-ATPH','XII','ATPH'),
(25,'XII-AKL','XII-AKL','XII','AKL');

/*Table structure for table `level` */

DROP TABLE IF EXISTS `level`;

CREATE TABLE `level` (
  `idlevel` int(11) NOT NULL AUTO_INCREMENT,
  `kode_level` varchar(20) DEFAULT NULL,
  `keterangan` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idlevel`),
  UNIQUE KEY `kode_level` (`kode_level`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `level` */

insert  into `level`(`idlevel`,`kode_level`,`keterangan`) values 
(1,'X','X'),
(2,'XI','XI'),
(3,'XII','XII');

/*Table structure for table `log` */

DROP TABLE IF EXISTS `log`;

CREATE TABLE `log` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `text` varchar(20) NOT NULL,
  `date` varchar(20) NOT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `log` */

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `ipaddress` varchar(20) DEFAULT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `login` */

/*Table structure for table `mapel` */

DROP TABLE IF EXISTS `mapel`;

CREATE TABLE `mapel` (
  `id_mapel` int(11) NOT NULL AUTO_INCREMENT,
  `idpk` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `idguru` int(11) NOT NULL,
  `KodeMapel` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL COMMENT 'Kode Mata Pelajaran',
  `nama` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `jml_soal` int(5) NOT NULL,
  `jml_esai` int(5) NOT NULL,
  `tampil_pg` int(5) NOT NULL,
  `tampil_esai` int(5) NOT NULL,
  `bobot_pg` int(5) NOT NULL,
  `bobot_esai` int(5) NOT NULL,
  `level` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `opsi` int(1) NOT NULL,
  `kelas` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `siswa` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT 'null',
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(2) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `statusujian` int(11) DEFAULT 0,
  `jenisSoalUjian` int(1) NOT NULL COMMENT '1 PG, 2 Esai, 3 PG Esai',
  `soalAgama` int(1) DEFAULT 0 COMMENT 'jenis soal agama',
  `soalAgamaList` varchar(100) DEFAULT 'umum' COMMENT 'list soal agama',
  `soalPaket` varchar(10) DEFAULT 'A' COMMENT 'jenis paket soal',
  `statusLock` tinyint(1) DEFAULT 0 COMMENT 'bank soal di lock',
  PRIMARY KEY (`id_mapel`),
  UNIQUE KEY `nama` (`nama`),
  KEY `idguru` (`idguru`),
  KEY `idguru_2` (`idguru`),
  KEY `KodeMapel` (`KodeMapel`),
  CONSTRAINT `mapel_ibfk_1` FOREIGN KEY (`idguru`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `mapel_ibfk_2` FOREIGN KEY (`KodeMapel`) REFERENCES `mata_pelajaran` (`kode_mapel`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `mapel` */

insert  into `mapel`(`id_mapel`,`idpk`,`idguru`,`KodeMapel`,`nama`,`jml_soal`,`jml_esai`,`tampil_pg`,`tampil_esai`,`bobot_pg`,`bobot_esai`,`level`,`opsi`,`kelas`,`siswa`,`date`,`status`,`statusujian`,`jenisSoalUjian`,`soalAgama`,`soalAgamaList`,`soalPaket`,`statusLock`) values 
(41,'semua',262,'BINDO','MTK',8,0,8,0,100,0,'semua',5,'a:1:{i:0;s:5:\"semua\";}','a:1:{i:0;s:5:\"semua\";}','2025-02-12 21:08:08','1',0,1,0,'umum','A',1);

/*Table structure for table `mata_pelajaran` */

DROP TABLE IF EXISTS `mata_pelajaran`;

CREATE TABLE `mata_pelajaran` (
  `idmapel` int(11) NOT NULL AUTO_INCREMENT,
  `kode_mapel` varchar(100) NOT NULL,
  `nama_mapel` varchar(100) NOT NULL,
  `mata_pelajaran_id` varchar(100) DEFAULT NULL,
  `kode_level` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`idmapel`),
  UNIQUE KEY `kode_mapel` (`kode_mapel`),
  KEY `id_level` (`kode_level`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `mata_pelajaran` */

insert  into `mata_pelajaran`(`idmapel`,`kode_mapel`,`nama_mapel`,`mata_pelajaran_id`,`kode_level`) values 
(1,'BINDO','BAHASA INDONESIA','','XII'),
(2,'MTK','MATEMATIKA','','XII'),
(3,'BING','BAHASA INGGRIS','','XII'),
(4,'KIMIA','KIMIA','','XII'),
(6,'PKN','PENDIDIKAN KEWARGANEGARAAN','','XII'),
(7,'PJOK','PENJASKES','','XII'),
(8,'FISIKA','FISIKA','','XII'),
(9,'PAI','PENDIDIKAN AGAMA ISLAM','','XII'),
(10,'PRODTKJ','PRODUKTIF TKJ','','XII');

/*Table structure for table `materi2` */

DROP TABLE IF EXISTS `materi2`;

CREATE TABLE `materi2` (
  `materi2_id` int(5) NOT NULL AUTO_INCREMENT,
  `materi2_mapel` varchar(255) DEFAULT '0',
  `materi2_judul` varchar(255) DEFAULT NULL,
  `materi2_isi` longblob DEFAULT NULL,
  `materi2_file` varchar(255) DEFAULT NULL,
  `materi2_tgl_rilis` datetime DEFAULT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `kelas` varchar(255) NOT NULL,
  `materi2_tgl` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `url_youtube` longtext DEFAULT NULL,
  `url_gdrive` longtext DEFAULT NULL,
  `url_embed` varchar(255) DEFAULT NULL,
  `kode_level` varchar(20) DEFAULT NULL,
  `materi2_status` int(1) DEFAULT 1,
  `materi2_jenis` text DEFAULT NULL,
  `materi2_jenis2` int(1) DEFAULT NULL,
  PRIMARY KEY (`materi2_id`),
  KEY `id_guru` (`id_guru`),
  KEY `materi2_ibfk_2` (`materi2_mapel`),
  CONSTRAINT `materi2_ibfk_1` FOREIGN KEY (`id_guru`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `materi2_ibfk_2` FOREIGN KEY (`materi2_mapel`) REFERENCES `mata_pelajaran` (`kode_mapel`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `materi2` */

insert  into `materi2`(`materi2_id`,`materi2_mapel`,`materi2_judul`,`materi2_isi`,`materi2_file`,`materi2_tgl_rilis`,`id_guru`,`kelas`,`materi2_tgl`,`url_youtube`,`url_gdrive`,`url_embed`,`kode_level`,`materi2_status`,`materi2_jenis`,`materi2_jenis2`) values 
(1,'KIMIA','Cara Membaca','<p>Cara Membaca<br></p>',NULL,'2021-03-27 01:00:00',1,'a:1:{i:0;s:5:\"XIITP\";}','2021-03-27 14:42:46','','','','XII',1,NULL,NULL),
(2,'BINDO','BAHASA INDONESIA','','link-materi-mpls-gratis.jpg','2024-09-21 08:00:00',261,'a:2:{i:0;s:9:\"XII-TKRO1\";i:1;s:9:\"XII-TKRO2\";}','2024-09-21 08:31:23','','','','XII',1,NULL,NULL),
(3,'MTK','matematika','<p>asdwadsdaaw</p>','link-materi-mpls-gratis.jpg','2024-09-21 08:00:00',261,'a:1:{i:0;s:9:\"XII-TKRO2\";}','2024-09-21 08:32:08','','','','XII',1,NULL,NULL);

/*Table structure for table `materi_view` */

DROP TABLE IF EXISTS `materi_view`;

CREATE TABLE `materi_view` (
  `mtrViewId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id materi view',
  `mtrViewIdSiswa` int(11) DEFAULT NULL COMMENT 'id siswa',
  `mtrViewIdMateri` int(11) DEFAULT NULL COMMENT 'id materi',
  `mtrViewJenis` int(1) DEFAULT NULL COMMENT 'jenis view',
  `mtrViewDate` datetime DEFAULT NULL COMMENT 'date time view',
  `mtrViewStatus` int(1) DEFAULT NULL COMMENT 'status view',
  PRIMARY KEY (`mtrViewId`),
  KEY `mtrViewIdSiswa` (`mtrViewIdSiswa`),
  KEY `mtrViewIdMateri` (`mtrViewIdMateri`),
  CONSTRAINT `materi_view_ibfk_1` FOREIGN KEY (`mtrViewIdSiswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `materi_view_ibfk_2` FOREIGN KEY (`mtrViewIdMateri`) REFERENCES `materi2` (`materi2_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `materi_view` */

insert  into `materi_view`(`mtrViewId`,`mtrViewIdSiswa`,`mtrViewIdMateri`,`mtrViewJenis`,`mtrViewDate`,`mtrViewStatus`) values 
(5,543,2,1,'2024-09-21 08:31:10',1),
(6,543,2,2,'2024-09-21 08:31:38',1);

/*Table structure for table `nilai` */

DROP TABLE IF EXISTS `nilai`;

CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_ujian` int(11) NOT NULL COMMENT 'id ujian',
  `id_mapel` int(11) NOT NULL COMMENT 'kode bank soal',
  `id_siswa` int(11) NOT NULL,
  `kode_ujian` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `KodeMataPelajaran` varchar(100) DEFAULT NULL COMMENT 'kode mata pelajaran',
  `ujian_mulai` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `ujian_berlangsung` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ujian_selesai` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jml_benar` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jml_salah` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `bobot` varchar(10) DEFAULT NULL COMMENT 'bobot nilai',
  `skorMurni` varchar(10) DEFAULT NULL COMMENT 'sekormurni blm di format',
  `skor` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `total` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `status` varchar(1) DEFAULT NULL,
  `ipaddress` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `hasil` int(2) NOT NULL,
  `jawaban` text DEFAULT NULL,
  `jawaban_esai` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `online` int(1) NOT NULL DEFAULT 0,
  `blok` int(2) DEFAULT 0,
  `blokirStatus` int(1) DEFAULT 1 COMMENT '1 aktifkan sistem blokir',
  `blokBukaAdmin` int(1) DEFAULT 0 COMMENT '1 admin membuka blokir siswa',
  `jmlPelanggaran` int(11) DEFAULT 0 COMMENT 'total jumlah pelanggaran',
  `id_soal` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_opsi` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_esai` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai2` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `selesai` int(2) DEFAULT 0,
  `cek_tombol_selesai` int(2) DEFAULT 0,
  `nilaiPaketSoal` varchar(10) DEFAULT NULL COMMENT 'Paket Soal Di Ambil Siswa',
  PRIMARY KEY (`id_nilai`),
  KEY `id_ujian` (`id_ujian`),
  KEY `id_mapel` (`id_mapel`),
  KEY `id_siswa` (`id_siswa`),
  CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`id_ujian`) REFERENCES `ujian` (`id_ujian`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `nilai_ibfk_2` FOREIGN KEY (`id_mapel`) REFERENCES `mapel` (`id_mapel`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `nilai_ibfk_3` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=156 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `nilai` */

/*Table structure for table `nilai_pindah` */

DROP TABLE IF EXISTS `nilai_pindah`;

CREATE TABLE `nilai_pindah` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_ujian` int(11) NOT NULL COMMENT 'id ujian',
  `id_mapel` int(11) NOT NULL COMMENT 'kode bank',
  `id_siswa` int(11) NOT NULL,
  `kode_ujian` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `KodeMataPelajaran` varchar(100) DEFAULT NULL COMMENT 'kode mata pelajaran',
  `ujian_mulai` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `ujian_berlangsung` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ujian_selesai` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jml_benar` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jml_salah` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `bobot` varchar(10) DEFAULT NULL,
  `skorMurni` varchar(10) DEFAULT NULL,
  `skor` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `total` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '0',
  `status` varchar(1) DEFAULT NULL,
  `ipaddress` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `hasil` int(2) NOT NULL,
  `jawaban` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jawaban_esai` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `online` int(1) NOT NULL DEFAULT 0,
  `blok` int(2) DEFAULT 0,
  `id_soal` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_opsi` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `id_esai` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nilai_esai2` longtext CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `selesai` int(2) DEFAULT 0,
  `cek_tombol_selesai` int(2) DEFAULT 0,
  `nilaiPaketSoal` varchar(10) DEFAULT NULL COMMENT 'Paket Soal Di Ambil Siswa',
  `statusSinkron` tinyint(1) DEFAULT 0 COMMENT '1 sudah 0 blm',
  PRIMARY KEY (`id_nilai`),
  KEY `id_ujian` (`id_ujian`),
  KEY `id_mapel` (`id_mapel`),
  KEY `id_siswa` (`id_siswa`),
  CONSTRAINT `nilai_pindah_ibfk_1` FOREIGN KEY (`id_ujian`) REFERENCES `ujian` (`id_ujian`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `nilai_pindah_ibfk_2` FOREIGN KEY (`id_mapel`) REFERENCES `mapel` (`id_mapel`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `nilai_pindah_ibfk_3` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `nilai_pindah` */

/*Table structure for table `pengacak` */

DROP TABLE IF EXISTS `pengacak`;

CREATE TABLE `pengacak` (
  `id_pengacak` int(11) NOT NULL AUTO_INCREMENT,
  `id_ujian` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_soal` longtext DEFAULT NULL,
  `id_opsi` longtext DEFAULT NULL,
  `id_esai` longtext DEFAULT NULL,
  PRIMARY KEY (`id_pengacak`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `pengacak` */

/*Table structure for table `pengawas` */

DROP TABLE IF EXISTS `pengawas`;

CREATE TABLE `pengawas` (
  `id_pengawas` int(11) NOT NULL AUTO_INCREMENT,
  `nip` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `nama` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `jabatan` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `username` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `password` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `level` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `password2` text CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `id_kls` varchar(11) DEFAULT NULL,
  `id_jrs` varchar(11) DEFAULT NULL,
  `foto_pengawas` varchar(100) DEFAULT NULL,
  `pengawas_created` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pengawas`),
  KEY `id_kls` (`id_kls`),
  KEY `id_jrs` (`id_jrs`)
) ENGINE=InnoDB AUTO_INCREMENT=264 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;

/*Data for the table `pengawas` */

insert  into `pengawas`(`id_pengawas`,`nip`,`nama`,`jabatan`,`username`,`password`,`level`,`password2`,`id_kls`,`id_jrs`,`foto_pengawas`,`pengawas_created`) values 
(1,'-','administrator','','admin','$2y$10$3fVC8VJfm8ElEv6PNLT2R.XalOF.sFq7TOgJE54p5KQm2oL/0N1Im','admin',NULL,NULL,NULL,NULL,NULL),
(261,'-','Guru 1','','guru','$2y$10$Nyy9JY/ys68d8jeyDXHFQuzPpNriIgGH9aOaK2esECPTJzxC44t4G','guru',NULL,'','','2611665150880.jpeg','2022-10-07 08:54:40'),
(262,'-','Guru 2','guru','guru2','$2y$10$48yLeuzBy5NLnLQAw6qye.ySXCfrHrQ76OpYWDnrC7s72WY7bLZ06','guru',NULL,'','',NULL,'2022-04-01 13:46:11'),
(263,'123','Pengawas',NULL,'pengawas','$2y$10$Ey1eh94UgqpQia0z7fedZ.cAChTVOy56E.EaphEmyHfvz0ZRkxjGy','peng',NULL,NULL,NULL,NULL,'2023-11-23 09:17:17');

/*Table structure for table `pengumuman` */

DROP TABLE IF EXISTS `pengumuman`;

CREATE TABLE `pengumuman` (
  `id_pengumuman` int(5) NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `user` int(3) NOT NULL,
  `text` longtext NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `pnKelas` varchar(255) DEFAULT NULL,
  `pnLevel` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_pengumuman`),
  KEY `user` (`user`),
  CONSTRAINT `pengumuman_ibfk_1` FOREIGN KEY (`user`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `pengumuman` */

/*Table structure for table `pk` */

DROP TABLE IF EXISTS `pk`;

CREATE TABLE `pk` (
  `idpk` int(11) NOT NULL AUTO_INCREMENT,
  `id_pk` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `program_keahlian` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`idpk`),
  UNIQUE KEY `id_pk` (`id_pk`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `pk` */

insert  into `pk`(`idpk`,`id_pk`,`program_keahlian`) values 
(1,'TKRO','TKRO'),
(2,'TKJ','TKJ'),
(3,'ATPH','ATPH'),
(4,'AKL','AKL'),
(5,'DKV','DKV');

/*Table structure for table `referensi_jurusan` */

DROP TABLE IF EXISTS `referensi_jurusan`;

CREATE TABLE `referensi_jurusan` (
  `jurusan_id` varchar(10) NOT NULL,
  `nama_jurusan` varchar(100) DEFAULT NULL,
  `untuk_sma` int(1) NOT NULL,
  `untuk_smk` int(1) NOT NULL,
  `jenjang_pendidikan_id` int(1) DEFAULT NULL,
  PRIMARY KEY (`jurusan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `referensi_jurusan` */

/*Table structure for table `ruang` */

DROP TABLE IF EXISTS `ruang`;

CREATE TABLE `ruang` (
  `kode_ruang` varchar(10) NOT NULL,
  `keterangan` varchar(30) NOT NULL,
  PRIMARY KEY (`kode_ruang`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `ruang` */

insert  into `ruang`(`kode_ruang`,`keterangan`) values 
('R1','R1'),
('R10','R10'),
('R11','R11'),
('R12','R12'),
('R13','R13'),
('R14','R14'),
('R2','R2'),
('R3','R3'),
('R4','R4'),
('R5','R5'),
('R6','R6'),
('R7','R7'),
('R8','R8'),
('R9','R9');

/*Table structure for table `savsoft_options` */

DROP TABLE IF EXISTS `savsoft_options`;

CREATE TABLE `savsoft_options` (
  `oid` int(11) NOT NULL AUTO_INCREMENT,
  `qid` int(11) NOT NULL,
  `q_option` text NOT NULL,
  `q_option_match` varchar(1000) DEFAULT NULL,
  `score` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`oid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `savsoft_options` */

/*Table structure for table `savsoft_qbank` */

DROP TABLE IF EXISTS `savsoft_qbank`;

CREATE TABLE `savsoft_qbank` (
  `qid` int(11) NOT NULL AUTO_INCREMENT,
  `question_type` varchar(100) NOT NULL DEFAULT 'Multiple Choice Single Answer',
  `question` text NOT NULL,
  `description` text NOT NULL,
  `cid` int(11) NOT NULL,
  `lid` int(11) NOT NULL,
  `no_time_served` int(11) NOT NULL DEFAULT 0,
  `no_time_corrected` int(11) NOT NULL DEFAULT 0,
  `no_time_incorrected` int(11) NOT NULL DEFAULT 0,
  `no_time_unattempted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`qid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `savsoft_qbank` */

/*Table structure for table `semester` */

DROP TABLE IF EXISTS `semester`;

CREATE TABLE `semester` (
  `semester_id` varchar(5) NOT NULL,
  `tahun_ajaran_id` varchar(4) NOT NULL,
  `nama_semester` varchar(50) NOT NULL,
  `semester` int(1) NOT NULL,
  `periode_aktif` enum('1','0') NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  PRIMARY KEY (`semester_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `semester` */

/*Table structure for table `server` */

DROP TABLE IF EXISTS `server`;

CREATE TABLE `server` (
  `kode_server` varchar(20) NOT NULL,
  `nama_server` varchar(30) NOT NULL,
  `status` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `server` */

insert  into `server`(`kode_server`,`nama_server`,`status`) values 
('SR01','SR01','aktif');

/*Table structure for table `sesi` */

DROP TABLE IF EXISTS `sesi`;

CREATE TABLE `sesi` (
  `kode_sesi` varchar(10) NOT NULL,
  `nama_sesi` varchar(30) NOT NULL,
  PRIMARY KEY (`kode_sesi`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `sesi` */

insert  into `sesi`(`kode_sesi`,`nama_sesi`) values 
('1','1'),
('2','2');

/*Table structure for table `session` */

DROP TABLE IF EXISTS `session`;

CREATE TABLE `session` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_time` varchar(10) NOT NULL,
  `session_hash` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `session` */

/*Table structure for table `setting` */

DROP TABLE IF EXISTS `setting`;

CREATE TABLE `setting` (
  `id_setting` int(11) NOT NULL AUTO_INCREMENT,
  `aplikasi` varchar(100) DEFAULT NULL,
  `kode_sekolah` varchar(10) DEFAULT NULL,
  `sekolah` varchar(50) DEFAULT NULL,
  `jenjang` varchar(5) DEFAULT NULL,
  `kepsek` varchar(50) DEFAULT NULL,
  `nip` varchar(30) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `kecamatan` varchar(50) DEFAULT NULL,
  `kota` varchar(30) DEFAULT NULL,
  `telp` varchar(20) DEFAULT NULL,
  `XProv` varchar(50) DEFAULT NULL,
  `XKab` varchar(50) DEFAULT NULL,
  `XKec` varchar(50) DEFAULT NULL,
  `fax` varchar(20) DEFAULT NULL,
  `web` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `logo` text DEFAULT NULL,
  `header` text DEFAULT NULL,
  `header_kartu` text DEFAULT NULL,
  `nama_ujian` text DEFAULT NULL,
  `versi` varchar(10) DEFAULT NULL,
  `ip_server` varchar(100) DEFAULT NULL,
  `waktu` varchar(50) DEFAULT NULL,
  `server` varchar(50) DEFAULT NULL,
  `id_server` varchar(50) DEFAULT NULL,
  `db_folder` varchar(50) DEFAULT NULL,
  `db_host` varchar(50) DEFAULT NULL,
  `db_user` varchar(50) DEFAULT NULL,
  `db_pass` varchar(50) DEFAULT NULL,
  `db_name` varchar(50) DEFAULT NULL,
  `db_token` varchar(100) DEFAULT NULL,
  `db_token1` varchar(100) DEFAULT NULL,
  `tokenApi` varchar(255) DEFAULT NULL,
  `sekolah_id` varchar(50) DEFAULT NULL,
  `npsn` varchar(10) DEFAULT NULL,
  `kartu_atas` int(11) DEFAULT NULL,
  `kartu_kiri` int(11) DEFAULT NULL,
  `url_host` varchar(100) DEFAULT NULL,
  `kartu_tinggi` int(11) DEFAULT NULL,
  `kartu_lebar` int(11) DEFAULT NULL,
  `protek` varchar(100) DEFAULT NULL,
  `nip_protek` varchar(30) DEFAULT NULL,
  `catat_login` int(1) DEFAULT 1,
  `izin_pass` int(1) DEFAULT 0,
  `izin_materi` int(1) DEFAULT 0,
  `izin_tugas` int(1) DEFAULT 0,
  `izin_info` int(1) DEFAULT 0,
  `izin_ujian` int(1) DEFAULT 0,
  `izin_status` tinyint(1) DEFAULT 0,
  `izin_sinkron` tinyint(1) DEFAULT 0 COMMENT 'fitur sinkron',
  `elerning` tinyint(1) DEFAULT 0 COMMENT 'aktif elerning',
  `folder_admin` varchar(100) DEFAULT NULL,
  `namapjj` varchar(255) DEFAULT NULL,
  `izin_absen` int(1) DEFAULT 0 COMMENT 'izin absen sekolah',
  `izin_absen_mapel` int(1) DEFAULT 0 COMMENT 'izin absen mapel',
  `izi_foto_absen` int(1) DEFAULT 0 COMMENT 'izin upload foto absen',
  `LoginSiswaMainten` int(1) DEFAULT 0 COMMENT 'Mainten Login Siswa',
  `IsiPesanSingkat` varchar(200) DEFAULT NULL COMMENT 'Isi Pesan Singkat Login Siswa',
  `JudulPesanSingkat` varchar(100) DEFAULT NULL COMMENT 'Judul Pesan Singkat Login Siswa',
  `mode_jawab` int(1) DEFAULT 0,
  `lisensiId` varchar(255) DEFAULT NULL,
  `namaSekolah` varchar(255) DEFAULT NULL,
  `barer` varchar(255) DEFAULT NULL,
  `lockBankSoal` tinyint(1) DEFAULT 0 COMMENT 'lock semua bank soal',
  PRIMARY KEY (`id_setting`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `setting` */

insert  into `setting`(`id_setting`,`aplikasi`,`kode_sekolah`,`sekolah`,`jenjang`,`kepsek`,`nip`,`alamat`,`kecamatan`,`kota`,`telp`,`XProv`,`XKab`,`XKec`,`fax`,`web`,`email`,`logo`,`header`,`header_kartu`,`nama_ujian`,`versi`,`ip_server`,`waktu`,`server`,`id_server`,`db_folder`,`db_host`,`db_user`,`db_pass`,`db_name`,`db_token`,`db_token1`,`tokenApi`,`sekolah_id`,`npsn`,`kartu_atas`,`kartu_kiri`,`url_host`,`kartu_tinggi`,`kartu_lebar`,`protek`,`nip_protek`,`catat_login`,`izin_pass`,`izin_materi`,`izin_tugas`,`izin_info`,`izin_ujian`,`izin_status`,`izin_sinkron`,`elerning`,`folder_admin`,`namapjj`,`izin_absen`,`izin_absen_mapel`,`izi_foto_absen`,`LoginSiswaMainten`,`IsiPesanSingkat`,`JudulPesanSingkat`,`mode_jawab`,`lisensiId`,`namaSekolah`,`barer`,`lockBankSoal`) values 
(1,'CANDY REDIS','CANDY','CANDY REDIS','SMK','NAMA KEPALA SEKOLAH','-','Jl.Pisang 163 Braja Sakti Way Jepara Lampung Timur ','WAY JEPARAA','LAMPUNG TIMUR','082338724990','Pilih','','','02195878050','nama web','redis@candy.com','dist/img/logo58.png','Laporan Ujian Sekolah','UJIAN SEKOLAH','Ujian Sekolah','2.5','192.168.99.199','Asia/Jakarta','pusat','LB2','','https://smklb2.tech/','root','','','6Dm9keipULhss7iCTA476sFQMWX9Y8','6Dm9keipULhss7iCTA476sFQMWX9Y8','nRl3SzIhbGpLe5SxmCApMD1yH4J8oE','8cce47df-aae7-4274-83cb-5af3093eab56','69787351',12,50,'',40,90,'NAMA OPERATOR ','-',0,0,1,1,1,1,1,1,1,'0',' ',0,0,0,0,'Dengan Ilmu Kita Menuju Kemuliaan','Ki Hadjar Dewantara',1,'SMKBUDIUTOMOWJ_WAYJEPARA','SMK BUDI UTOMO WAY JEPARA','6Dm9keipULhss7iCTA476sFQMWX9Y8',0);

/*Table structure for table `sinkron` */

DROP TABLE IF EXISTS `sinkron`;

CREATE TABLE `sinkron` (
  `id_singkron` int(11) NOT NULL AUTO_INCREMENT,
  `nama_data` varchar(50) NOT NULL,
  `jumlah` varchar(50) DEFAULT NULL,
  `tanggal` varchar(50) DEFAULT NULL,
  `status_sinkron` int(11) DEFAULT NULL,
  `jumlah_server` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_singkron`,`nama_data`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `sinkron` */

insert  into `sinkron`(`id_singkron`,`nama_data`,`jumlah`,`tanggal`,`status_sinkron`,`jumlah_server`) values 
(1,'KELAS','','',0,''),
(2,'DATA_MASTER','','',0,''),
(3,'SISWA','','',0,''),
(4,'MAPEL','','',0,''),
(5,'BANK_SOAL','','',0,''),
(6,'SOAL','','',0,''),
(7,'JADWAL',NULL,NULL,0,NULL),
(8,'SETTING',NULL,NULL,0,NULL),
(9,'FILE_PENDUKUNG',NULL,NULL,0,NULL);

/*Table structure for table `siswa` */

DROP TABLE IF EXISTS `siswa`;

CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL AUTO_INCREMENT,
  `id_kelas` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idpk` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nis` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `no_peserta` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `firt_nama` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nama` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `level` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ruang` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sesi` int(2) DEFAULT NULL,
  `username` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `password` text CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `foto` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `server` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `jenis_kelamin` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `agama` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `status_siswa` int(1) DEFAULT 1,
  `soalPaket` varchar(10) DEFAULT 'A' COMMENT 'paket soal pada siswa',
  PRIMARY KEY (`id_siswa`),
  KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=691 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `siswa` */

insert  into `siswa`(`id_siswa`,`id_kelas`,`idpk`,`nis`,`no_peserta`,`firt_nama`,`nama`,`level`,`ruang`,`sesi`,`username`,`password`,`foto`,`server`,`jenis_kelamin`,`agama`,`status_siswa`,`soalPaket`) values 
(1,'X-TKRO1','TKRO','232410001','10001','PRANATA','ABIM PRANATA','X','R1',1,'hs001','hs001','','SR01',NULL,'islam',1,'A'),
(2,'X-TKRO1','TKRO','232410002','10002','AAN','ACEP AAN KURNIAWAN NUGRAHA','X','R1',1,'hs002','ps002','','SR01',NULL,'islam',1,'A'),
(3,'X-TKRO1','TKRO','232410006','10003','TIYAN','ADE TIYAN SEPTIYANSAH','X','R1',1,'hs003','ps003','','SR01',NULL,'islam',1,'A'),
(4,'X-TKRO1','TKRO','232410008','10004','KURNIAWAN','ADI KURNIAWAN','X','R1',1,'hs004','ps004','','SR01',NULL,'islam',1,'A'),
(5,'X-TKRO1','TKRO','232410009','10005','NURFADILAH','ADI NURFADILAH','X','R1',1,'hs005','ps005','','SR01',NULL,'islam',1,'A'),
(6,'X-TKRO1','TKRO','232410010','10006','SURYA','ADI SURYA','X','R1',1,'hs006','ps006','','SR01',NULL,'islam',1,'A'),
(7,'X-TKRO1','TKRO','232410043','10007','WIJAKSANA','ARIF WIJAKSANA','X','R1',1,'hs007','ps007','','SR01',NULL,'islam',1,'A'),
(8,'X-TKRO1','TKRO','232410044','10008','RAMDANI','ARSI RAMDANI','X','R1',1,'hs008','ps008','','SR01',NULL,'islam',1,'A'),
(9,'X-TKRO1','TKRO','232410046','10009','RAMDANI','ARYA RAMDANI','X','R1',1,'hs009','ps009','','SR01',NULL,'islam',1,'A'),
(10,'X-TKRO1','TKRO','232410052','10010','RAPLIAWAN','AWAN RAPLIAWAN RUSYANA','X','R1',1,'hs010','ps010','','SR01',NULL,'islam',1,'A'),
(11,'X-TKRO1','TKRO','232410054','10011','NURRIZKI','AZRIEL NURRIZKI','X','R1',1,'hs011','ps011','','SR01',NULL,'islam',1,'A'),
(12,'X-TKRO1','TKRO','232410056','10012','RIZAL','CEVIAN RIZAL SIDIK','X','R1',1,'hs012','ps012','','SR01',NULL,'islam',1,'A'),
(13,'X-TKRO1','TKRO','232410061','10013','APRILIAN','DANDA APRILIAN FIRMANSYAH','X','R1',1,'hs013','ps013','','SR01',NULL,'islam',1,'A'),
(14,'X-TKRO1','TKRO','232410067','10014','GUNAWAN','DENDRI GUNAWAN','X','R1',1,'hs014','ps014','','SR01',NULL,'islam',1,'A'),
(15,'X-TKRO1','TKRO','232410119','10015','SOPIYAN','IYAN SOPIYAN','X','R1',1,'hs015','ps015','','SR01',NULL,'islam',1,'A'),
(16,'X-TKRO1','TKRO','232410120','10016','FAISAL','JAJANG FAISAL','X','R1',1,'hs016','ps016','','SR01',NULL,'islam',1,'A'),
(17,'X-TKRO1','TKRO','232410123','10017','JULISTIANA','JULISTIANA','X','R1',1,'hs017','ps017','','SR01',NULL,'islam',1,'A'),
(18,'X-TKRO1','TKRO','232410127','10018','RIZKY','LAMPAR RIZKY','X','R1',1,'hs018','ps018','','SR01',NULL,'islam',1,'A'),
(19,'X-TKRO1','TKRO','232410141','10019','MELANI','MEMEY MELANI','X','R1',1,'hs019','ps019','','SR01',NULL,'islam',1,'A'),
(20,'X-TKRO1','TKRO','232410183','10020','MUHAMMAD','RADITYA MUHAMMAD ILHAM','X','R1',1,'hs020','ps020','','SR01',NULL,'islam',1,'A'),
(21,'X-TKRO1','TKRO','232410184','10021','ALPIANDI','RAFI ALPIANDI','X','R1',1,'hs021','ps021','','SR01',NULL,'islam',1,'A'),
(22,'X-TKRO1','TKRO','232410187','10022','RAMLAN','RAMLAN','X','R1',1,'hs022','ps022','','SR01',NULL,'islam',1,'A'),
(23,'X-TKRO1','TKRO','232410189','10023','DAMAYANTI','RAVILA DAMAYANTI','X','R1',1,'hs023','ps023','','SR01',NULL,'islam',1,'A'),
(24,'X-TKRO1','TKRO','232410191','10024','REHAN','REHAN','X','R1',1,'hs024','ps024','','SR01',NULL,'islam',1,'A'),
(25,'X-TKRO1','TKRO','232410194','10025','NURPAJAR','RENDRA NURPAJAR','X','R1',1,'hs025','ps025','','SR01',NULL,'islam',1,'A'),
(26,'X-TKRO1','TKRO','232410265','10026','AGUSTYAR','YOGA AGUSTYAR','X','R2',1,'hs026','ps026','','SR01',NULL,'islam',1,'A'),
(27,'X-TKRO1','TKRO','232410260','10027','KRISNA','WILDAN KRISNA PASHA','X','R2',1,'hs027','ps027','','SR01',NULL,'islam',1,'A'),
(28,'X-TKRO2','TKRO','232410016','10028','AGUS','AGUS','X','R2',1,'hs028','ps028','','SR01',NULL,'islam',1,'A'),
(29,'X-TKRO2','TKRO','232410017','10029','GUNAWAN','AGUS GUNAWAN','X','R2',1,'hs029','ps029','','SR01',NULL,'islam',1,'A'),
(30,'X-TKRO2','TKRO','232410020','10030','RAHAYU','AKBAR RAHAYU','X','R2',1,'hs030','ps030','','SR01',NULL,'islam',1,'A'),
(31,'X-TKRO2','TKRO','232410021','10031','FIKRY','AL FIKRY ADITYA PUTERA','X','R2',1,'hs031','ps031','','SR01',NULL,'islam',1,'A'),
(32,'X-TKRO2','TKRO','232410022','10032','MAULANA','ALDI MAULANA','X','R2',1,'hs032','ps032','','SR01',NULL,'islam',1,'A'),
(33,'X-TKRO2','TKRO','232410025','10033','MUHAMAD','ALPI MUHAMAD RIZA','X','R2',1,'hs033','ps033','','SR01',NULL,'islam',1,'A'),
(34,'X-TKRO2','TKRO','232410026','10034','NALAR','ALSA NALAR FALAHI','X','R2',1,'hs034','ps034','','SR01',NULL,'islam',1,'A'),
(35,'X-TKRO2','TKRO','232410284','10035','NUGRAHA','BRIAN NUGRAHA FIRELY','X','R2',1,'hs035','ps035','','SR01',NULL,'islam',1,'A'),
(36,'X-TKRO2','TKRO','232410066','10036','GUNAWAN','DENDRA GUNAWAN','X','R2',1,'hs036','ps036','','SR01',NULL,'islam',1,'A'),
(37,'X-TKRO2','TKRO','232410069','10037','YULIANDANI','DESTRA YULIANDANI','X','R2',1,'hs037','ps037','','SR01',NULL,'islam',1,'A'),
(38,'X-TKRO2','TKRO','232410074','10038','HAIKAL','DIAN HAIKAL ABDUL AZIZ','X','R2',1,'hs038','ps038','','SR01',NULL,'islam',1,'A'),
(39,'X-TKRO2','TKRO','232410082','10039','AKBAR','FADILLAH AKBAR RAMDHANI','X','R2',1,'hs039','ps039','','SR01',NULL,'islam',1,'A'),
(40,'X-TKRO2','TKRO','232410083','10040','AZID','FAHMI AZID NURFADILAH','X','R2',1,'hs040','ps040','','SR01',NULL,'islam',1,'A'),
(41,'X-TKRO2','TKRO','232410086','10041','MUHAMAD','FAISAL MUHAMAD RIDWAN','X','R2',1,'hs041','ps041','','SR01',NULL,'islam',1,'A'),
(42,'X-TKRO2','TKRO','232410089','10042','SEPTIAN','FAJAR SEPTIAN','X','R2',1,'hs042','ps042','','SR01',NULL,'islam',1,'A'),
(43,'X-TKRO2','TKRO','232410112','10043','AIDIL','IRFI AIDIL FADILAH','X','R2',1,'hs043','ps043','','SR01',NULL,'islam',1,'A'),
(44,'X-TKRO2','TKRO','232410137','10044','RIZKY','MAULANA RIZKY','X','R2',1,'hs044','ps044','','SR01',NULL,'islam',1,'A'),
(45,'X-TKRO2','TKRO','232410148','10045','ARDA','MUHAMAD ARDA BILI HIDAYAT','X','R2',1,'hs045','ps045','','SR01',NULL,'islam',1,'A'),
(46,'X-TKRO2','TKRO','232410150','10046','HAIKAL','MUHAMAD HAIKAL FADILAH','X','R2',1,'hs046','ps046','','SR01',NULL,'islam',1,'A'),
(47,'X-TKRO2','TKRO','232410152','10047','RIFQI','MUHAMAD RIFQI','X','R2',1,'hs047','ps047','','SR01',NULL,'islam',1,'A'),
(48,'X-TKRO2','TKRO','232410153','10048','RIKI','MUHAMAD RIKI ALFANDI','X','R2',1,'hs048','ps048','','SR01',NULL,'islam',1,'A'),
(49,'X-TKRO2','TKRO','232410154','10049','RIZKY','MUHAMAD RIZKY ABDILLAH','X','R2',1,'hs049','ps049','','SR01',NULL,'islam',1,'A'),
(50,'X-TKRO2','TKRO','232410202','10050','FADILAH','REZA FADILAH','X','R2',1,'hs050','ps050','','SR01',NULL,'islam',1,'A'),
(51,'X-TKRO2','TKRO','232410207','10051','NUR','RIFALDO NUR PALAH','X','R3',1,'hs051','ps051','','SR01',NULL,'islam',1,'A'),
(52,'X-TKRO2','TKRO','232410208','10052','SEPTIAWAN','RIFDA SEPTIAWAN','X','R3',1,'hs052','ps052','','SR01',NULL,'islam',1,'A'),
(53,'X-TKRO2','TKRO','232410210','10053','HERYADI','RIFKI HERYADI PRAJA SUPRIATNA','X','R3',1,'hs053','ps053','','SR01',NULL,'islam',1,'A'),
(54,'X-TKRO2','TKRO','232410211','10054','HIDAYATTULOH','RIFKI HIDAYATTULOH','X','R3',1,'hs054','ps054','','SR01',NULL,'islam',1,'A'),
(55,'X-TKRO2','TKRO','232410213','10055','MULYANA','RIJAL MULYANA','X','R3',1,'hs055','ps055','','SR01',NULL,'islam',1,'A'),
(56,'X-TKRO2','TKRO','232410214','10056','RIJWANDI','RIJWANDI ','X','R3',1,'hs056','ps056','','SR01',NULL,'islam',1,'A'),
(57,'X-TKRO2','TKRO','232410223','10057','HERMANSYAH','RIZKI HERMANSYAH','X','R3',1,'hs057','ps057','','SR01',NULL,'islam',1,'A'),
(58,'X-TKRO3','TKRO','232410282','10058','ROHMAN','ABDUR ROHMAN ALGHOFIQI','X','R3',1,'hs058','ps058','','SR01',NULL,'islam',1,'A'),
(59,'X-TKRO3','TKRO','232410283','10059','FRIADI','ALDA FRIADI','X','R3',1,'hs059','ps059','','SR01',NULL,'islam',1,'A'),
(60,'X-TKRO3','TKRO','232410030','10060','SUGANDI','ANDI SUGANDI','X','R3',1,'hs060','ps060','','SR01',NULL,'islam',1,'A'),
(61,'X-TKRO3','TKRO','232410035','10061','HERDIAN','ANDRA HERDIAN','X','R3',1,'hs061','ps061','','SR01',NULL,'islam',1,'A'),
(62,'X-TKRO3','TKRO','232410039','10062','YANUAR','ARDI YANUAR','X','R3',1,'hs062','ps062','','SR01',NULL,'islam',1,'A'),
(63,'X-TKRO3','TKRO','232410040','10063','LIMPERMANA','ARDIYANSAH LIMPERMANA','X','R3',1,'hs063','ps063','','SR01',NULL,'islam',1,'A'),
(64,'X-TKRO3','TKRO','232410041','10064','APRIANSYAH','ARFI APRIANSYAH','X','R3',1,'hs064','ps064','','SR01',NULL,'islam',1,'A'),
(65,'X-TKRO3','TKRO','232410042','10065','MEILANDRI','ARI MEILANDRI','X','R3',1,'hs065','ps065','','SR01',NULL,'islam',1,'A'),
(66,'X-TKRO3','TKRO','232410090','10066','FIRANSYAH','FAREL FIRANSYAH','X','R3',1,'hs066','ps066','','SR01',NULL,'islam',1,'A'),
(67,'X-TKRO3','TKRO','232410091','10067','PRATAMA','FAREL PRATAMA PUTRA','X','R3',1,'hs067','ps067','','SR01',NULL,'islam',1,'A'),
(68,'X-TKRO3','TKRO','232410096','10068','ADRIAN','GALANG ADRIAN RIFAI','X','R3',1,'hs068','ps068','','SR01',NULL,'islam',1,'A'),
(69,'X-TKRO3','TKRO','232410097','10069','GUNAWAN','GIRI GUNAWAN','X','R3',1,'hs069','ps069','','SR01',NULL,'islam',1,'A'),
(70,'X-TKRO3','TKRO','232410098','10070','FADLI','HASBI FADLI AROYAN','X','R3',1,'hs070','ps070','','SR01',NULL,'islam',1,'A'),
(71,'X-TKRO3','TKRO','232410103','10071','PUTRA','ILHAM PUTRA PERMANA','X','R3',1,'hs071','ps071','','SR01',NULL,'islam',1,'A'),
(72,'X-TKRO3','TKRO','232410110','10072','NURUL','IQBAL NURUL IHSAN','X','R3',1,'hs072','ps072','','SR01',NULL,'islam',1,'A'),
(73,'X-TKRO3','TKRO','232410121','10073','FANJI','JAJANG FANJI ','X','R3',1,'hs073','ps073','','SR01',NULL,'islam',1,'A'),
(74,'X-TKRO3','TKRO','232410155','10074','SURYAMAN','MUHAMAD SURYAMAN','X','R3',1,'hs074','ps074','','SR01',NULL,'islam',1,'A'),
(75,'X-TKRO3','TKRO','232410156','10075','AL','MUHAMMAD AL BANNI WAIZAL QORNNY','X','R3',1,'hs075','ps075','','SR01',NULL,'islam',1,'A'),
(76,'X-TKRO3','TKRO','232410157','10076','NUZMA','NABIL NUZMA AULIA','X','R4',1,'hs076','ps076','','SR01',NULL,'islam',1,'A'),
(77,'X-TKRO3','TKRO','232410168','10077','ANGGA','NIJAR ANGGA SEPTIADI','X','R4',1,'hs077','ps077','','SR01',NULL,'islam',1,'A'),
(78,'X-TKRO3','TKRO','232410177','10078','BRAZIA','PAUL BRAZIA','X','R4',1,'hs078','ps078','','SR01',NULL,'islam',1,'A'),
(79,'X-TKRO3','TKRO','232410178','10079','NURDIANA','PEBI NURDIANA','X','R4',1,'hs079','ps079','','SR01',NULL,'islam',1,'A'),
(80,'X-TKRO3','TKRO','232410180','10080','NURDIANSYAH','PIRDAN NURDIANSYAH','X','R4',1,'hs080','ps080','','SR01',NULL,'islam',1,'A'),
(81,'X-TKRO3','TKRO','232410217','10081','ADITIA','RIO ADITIA NUGRAHA','X','R4',1,'hs081','ps081','','SR01',NULL,'islam',1,'A'),
(82,'X-TKRO3','TKRO','232410220','10082','SAEPUL','RISKI SAEPUL ROHMAN','X','R4',1,'hs082','ps082','','SR01',NULL,'islam',1,'A'),
(83,'X-TKRO3','TKRO','232410223','10083','HERMANSYAH','RIZKI HERMANSYAH','X','R4',1,'hs083','ps083','','SR01',NULL,'islam',1,'A'),
(84,'X-TKRO3','TKRO','232410261','10084','NAZRUL','WILDAN NAZRUL AZIS','X','R4',1,'hs084','ps084','','SR01',NULL,'islam',1,'A'),
(85,'X-TKRO3','TKRO','232410264','10085','WIRADONA','WIRADONA','X','R4',1,'hs085','ps085','','SR01',NULL,'islam',1,'A'),
(86,'X-TKRO3','TKRO','232410269','10086','SURYA','ZIDAN SURYA PAMUNGKAS','X','R4',1,'hs086','ps086','','SR01',NULL,'islam',1,'A'),
(87,'X-TKJ1','TKJ','232410004','10087','HILMAN','ADE HILMAN','X','R4',1,'hs087','ps087','','SR01',NULL,'islam',1,'A'),
(88,'X-TKJ1','TKJ','232410005','10088','REPAN','ADE REPAN SUBAGJA','X','R4',1,'hs088','ps088','','SR01',NULL,'islam',1,'A'),
(89,'X-TKJ1','TKJ','232410024','10089','MUSTOPA','ALJI MUSTOPA','X','R4',1,'hs089','ps089','','SR01',NULL,'islam',1,'A'),
(90,'X-TKJ1','TKJ','232410034','10090','SUCI','ANDINI SUCI SETIAWATI','X','R4',1,'hs090','ps090','','SR01',NULL,'islam',1,'A'),
(91,'X-TKJ1','TKJ','232410038','10091','SITI','ANNISA SITI UTAMI','X','R4',1,'hs091','ps091','','SR01',NULL,'islam',1,'A'),
(92,'X-TKJ1','TKJ','232410049','10092','ANGGA','ASEP ANGGA RAMADHANI','X','R4',1,'hs092','ps092','','SR01',NULL,'islam',1,'A'),
(93,'X-TKJ1','TKJ','232410062','10093','DANDI','DANDI','X','R4',1,'hs093','ps093','','SR01',NULL,'islam',1,'A'),
(94,'X-TKJ1','TKJ','232410063','10094','WISNU','DARWIS WISNU KUSUMA','X','R4',1,'hs094','ps094','','SR01',NULL,'islam',1,'A'),
(95,'X-TKJ1','TKJ','232410071','10095','JULLIANI','DEVA JULLIANI','X','R4',1,'hs095','ps095','','SR01',NULL,'islam',1,'A'),
(96,'X-TKJ1','TKJ','232410077','10096','OKTAPIANI','DISI OKTAPIANI','X','R4',1,'hs096','ps096','','SR01',NULL,'islam',1,'A'),
(97,'X-TKJ1','TKJ','232410079','10097','OKTAPIANI','EGA OKTAPIANI','X','R4',1,'hs097','ps097','','SR01',NULL,'islam',1,'A'),
(98,'X-TKJ1','TKJ','232410108','10098','NURDIANSYAH','INTAN NURDIANSYAH PUTRI','X','R4',1,'hs098','ps098','','SR01',NULL,'islam',1,'A'),
(99,'X-TKJ1','TKJ','232410109','10099','MUHAMMAD','IQBAL MUHAMMAD AR ROJBI','X','R4',1,'hs099','ps099','','SR01',NULL,'islam',1,'A'),
(100,'X-TKJ1','TKJ','232410124','10100','ABDUL','KAMALUDIN ABDUL HADI','X','R4',1,'hs100','ps100','','SR01',NULL,'islam',1,'A'),
(101,'X-TKJ1','TKJ','232410125','10101','RANGGA','KEPIN RANGGA YUDIRA','X','R5',1,'hs101','ps101','','SR01',NULL,'islam',1,'A'),
(102,'X-TKJ1','TKJ','232410128','10102','FADILAH','LATIF FADILAH MUBAROK','X','R5',1,'hs102','ps102','','SR01',NULL,'islam',1,'A'),
(103,'X-TKJ1','TKJ','232410136','10103','ALPA','MARSELA ALPA RIANTI','X','R5',1,'hs103','ps103','','SR01',NULL,'islam',1,'A'),
(104,'X-TKJ1','TKJ','232410143','10104','LINDA','MESA LINDA','X','R5',1,'hs104','ps104','','SR01',NULL,'islam',1,'A'),
(105,'X-TKJ1','TKJ','232410146','10105','PRANATA','MUGIA PRANATA YUGA','X','R5',1,'hs105','ps105','','SR01',NULL,'islam',1,'A'),
(106,'X-TKJ1','TKJ','232410147','10106','AKBAR','MUHAMAD AKBAR NUR IMAN','X','R5',1,'hs106','ps106','','SR01',NULL,'islam',1,'A'),
(107,'X-TKJ1','TKJ','232410169','10107','MUTIA','NINDA MUTIA','X','R5',1,'hs107','ps107','','SR01',NULL,'islam',1,'A'),
(108,'X-TKJ1','TKJ','232410170','10108','BELA','NINDIA BELA PRIATNA','X','R5',1,'hs108','ps108','','SR01',NULL,'islam',1,'A'),
(109,'X-TKJ1','TKJ','232410185','10109','SITI','RAHMA SITI NUR ALIFAH','X','R5',1,'hs109','ps109','','SR01',NULL,'islam',1,'A'),
(110,'X-TKJ1','TKJ','232410186','10110','RAHMAWATI','RAHMAWATI','X','R5',1,'hs110','ps110','','SR01',NULL,'islam',1,'A'),
(111,'X-TKJ1','TKJ','232410196','10111','RESTI','RESTI','X','R5',1,'hs111','ps111','','SR01',NULL,'islam',1,'A'),
(112,'X-TKJ1','TKJ','232410203','10112','SRI','RICHA SRI WAHYUNI','X','R5',1,'hs112','ps112','','SR01',NULL,'islam',1,'A'),
(113,'X-TKJ1','TKJ','232410216','10113','MARLINA','RINA MARLINA','X','R5',1,'hs113','ps113','','SR01',NULL,'islam',1,'A'),
(114,'X-TKJ1','TKJ','232410218','10114','MULYADIN','RIPQI MULYADIN','X','R5',1,'hs114','ps114','','SR01',NULL,'islam',1,'A'),
(115,'X-TKJ1','TKJ','232410231','10115','ISTIQOMAH','SALSABILA ISTIQOMAH','X','R5',1,'hs115','ps115','','SR01',NULL,'islam',1,'A'),
(116,'X-TKJ1','TKJ','232410234','10116','RIZKI','SAPA RIZKI KAMILA','X','R5',1,'hs116','ps116','','SR01',NULL,'islam',1,'A'),
(117,'X-TKJ1','TKJ','232410243','10117','NUR','SITI NUR GUS TINA','X','R5',1,'hs117','ps117','','SR01',NULL,'islam',1,'A'),
(118,'X-TKJ1','TKJ','232410249','10118','DIARA','SYIFA DIARA PUTRI','X','R5',1,'hs118','ps118','','SR01',NULL,'islam',1,'A'),
(119,'X-TKJ1','TKJ','232410247','10119','SETIAWATI','SULIS SETIAWATI','X','R5',1,'hs119','ps119','','SR01',NULL,'islam',1,'A'),
(120,'X-TKJ1','TKJ','232410259','10120','FEBRIAN','WILDAN FEBRIAN','X','R5',1,'hs120','ps120','','SR01',NULL,'islam',1,'A'),
(121,'X-TKJ1','TKJ','232410263','10121','FEBRIANI','WINDI FEBRIANI','X','R5',1,'hs121','ps121','','SR01',NULL,'islam',1,'A'),
(122,'X-TKJ1','TKJ','232410280','10122','YUNANDI','YUDA YUNANDI','X','R5',1,'hs122','ps122','','SR01',NULL,'islam',1,'A'),
(123,'X-TKJ2','TKJ','232410007','10123','MULYADI','ADHI MULYADI ATMADIMAJA','X','R5',1,'hs123','ps123','','SR01',NULL,'islam',1,'A'),
(124,'X-TKJ2','TKJ','232410011','10124','PRATAMA','ADITIYA PRATAMA','X','R5',1,'hs124','ps124','','SR01',NULL,'islam',1,'A'),
(125,'X-TKJ2','TKJ','232410015','10125','MEILANI','AGNY MEILANI','X','R5',1,'hs125','ps125','','SR01',NULL,'islam',1,'A'),
(126,'X-TKJ2','TKJ','232410028','10126','MEI','AMEL MEI MELANI','X','R6',1,'hs126','ps126','','SR01',NULL,'islam',1,'A'),
(127,'X-TKJ2','TKJ','232410031','10127','PRATAMA','ANDIKA PRATAMA','X','R6',1,'hs127','ps127','','SR01',NULL,'islam',1,'A'),
(128,'X-TKJ2','TKJ','232410037','10128','APRILIA','ANNISA APRILIA','X','R6',1,'hs128','ps128','','SR01',NULL,'islam',1,'A'),
(129,'X-TKJ2','TKJ','232410050','10129','SARAH','ASMI SARAH','X','R6',1,'hs129','ps129','','SR01',NULL,'islam',1,'A'),
(130,'X-TKJ2','TKJ','232410051','10130','FAJRIAH','ASNA FAJRIAH','X','R6',1,'hs130','ps130','','SR01',NULL,'islam',1,'A'),
(131,'X-TKJ2','TKJ','232410055','10131','PUSPITA','BUNGA PUSPITA SARI','X','R6',1,'hs131','ps131','','SR01',NULL,'islam',1,'A'),
(132,'X-TKJ2','TKJ','232410064','10132','SITI','DEA SITI NURHAYATI','X','R6',1,'hs132','ps132','','SR01',NULL,'islam',1,'A'),
(133,'X-TKJ2','TKJ','232410065','10133','ANUGRAH','DEFCHA ANUGRAH ','X','R6',1,'hs133','ps133','','SR01',NULL,'islam',1,'A'),
(134,'X-TKJ2','TKJ','232410070','10134','AULIA','DETI AULIA','X','R6',1,'hs134','ps134','','SR01',NULL,'islam',1,'A'),
(135,'X-TKJ2','TKJ','232410084','10135','MARDIANSYAH','FAHRIN MARDIANSYAH','X','R6',1,'hs135','ps135','','SR01',NULL,'islam',1,'A'),
(136,'X-TKJ2','TKJ','232410088','10136','ROHMATULLOH','FAJAR ROHMATULLOH','X','R6',1,'hs136','ps136','','SR01',NULL,'islam',1,'A'),
(137,'X-TKJ2','TKJ','232410094','10137','FERDIANSYAH','FERDIANSYAH','X','R6',1,'hs137','ps137','','SR01',NULL,'islam',1,'A'),
(138,'X-TKJ2','TKJ','232410116','10138','DALFA','ISTI DALFA HOLISOH','X','R6',1,'hs138','ps138','','SR01',NULL,'islam',1,'A'),
(139,'X-TKJ2','TKJ','232410118','10139','IYAN','IYAN','X','R6',1,'hs139','ps139','','SR01',NULL,'islam',1,'A'),
(140,'X-TKJ2','TKJ','232410130','10140','NURCAHYANI','LINDA NURCAHYANI','X','R6',1,'hs140','ps140','','SR01',NULL,'islam',1,'A'),
(141,'X-TKJ2','TKJ','232410135','10141','AYU','MANDALA AYU','X','R6',1,'hs141','ps141','','SR01',NULL,'islam',1,'A'),
(142,'X-TKJ2','TKJ','232410138','10142','SITI','MAYA SITI YULIANI','X','R6',1,'hs142','ps142','','SR01',NULL,'islam',1,'A'),
(143,'X-TKJ2','TKJ','232410149','10143','AZKA','MUHAMAD AZKA ARIPIN JUNIOR','X','R6',1,'hs143','ps143','','SR01',NULL,'islam',1,'A'),
(144,'X-TKJ2','TKJ','232410151','10144','RANDI','MUHAMAD RANDI MULYADI KARTOBI PUTRA','X','R6',1,'hs144','ps144','','SR01',NULL,'islam',1,'A'),
(145,'X-TKJ2','TKJ','232410173','10145','FADILAH','NURUL FADILAH','X','R6',1,'hs145','ps145','','SR01',NULL,'islam',1,'A'),
(146,'X-TKJ2','TKJ','232410174','10146','RIDO','PAJAR RIDO','X','R6',1,'hs146','ps146','','SR01',NULL,'islam',1,'A'),
(147,'X-TKJ2','TKJ','232410175','10147','PITRIAJI','PANDU PITRIAJI','X','R6',1,'hs147','ps147','','SR01',NULL,'islam',1,'A'),
(148,'X-TKJ2','TKJ','232410280','10148','PARHAN','RANDIKA PARHAN','X','R6',1,'hs148','ps148','','SR01',NULL,'islam',1,'A'),
(149,'X-TKJ2','TKJ','232410188','10149','AYU','RANTINI AYU NINGSIH','X','R6',1,'hs149','ps149','','SR01',NULL,'islam',1,'A'),
(150,'X-TKJ2','TKJ','232410190','10150','RAYHAN','RAYHAN H A ','X','R6',1,'hs150','ps150','','SR01',NULL,'islam',1,'A'),
(151,'X-TKJ2','TKJ','232410204','10151','LUTFI','RIDHO LUTFI AFRIA','X','R7',1,'hs151','ps151','','SR01',NULL,'islam',1,'A'),
(152,'X-TKJ2','TKJ','232410205','10152','IKHMAL','RIFA IKHMAL FADILAH','X','R7',1,'hs152','ps152','','SR01',NULL,'islam',1,'A'),
(153,'X-TKJ2','TKJ','232410219','10153','ANDINI','RIRIN ANDINI','X','R7',1,'hs153','ps153','','SR01',NULL,'islam',1,'A'),
(154,'X-TKJ2','TKJ','232410222','10154','HERDIANSYAH','RIYAN HERDIANSYAH','X','R7',1,'hs154','ps154','','SR01',NULL,'islam',1,'A'),
(155,'X-TKJ2','TKJ','232410236','10155','DEWI','SATRINA DEWI','X','R7',1,'hs155','ps155','','SR01',NULL,'islam',1,'A'),
(156,'X-TKJ2','TKJ','232410237','10156','SEUTIANI','SELVI SEUTIANI AGUSTIN','X','R7',1,'hs156','ps156','','SR01',NULL,'islam',1,'A'),
(157,'X-TKJ2','TKJ','232410251','10157','AYU','TIARA AYU LESTARI','X','R7',1,'hs157','ps157','','SR01',NULL,'islam',1,'A'),
(158,'X-TKJ2','TKJ','232410267','10158','NAJWANDI','ZAKI NAJWANDI','X','R7',1,'hs158','ps158','','SR01',NULL,'islam',1,'A'),
(159,'X-TKJ3','TKJ','232410012','10159','MUSADAD','ADLI MUSADAD','X','R7',1,'hs159','ps159','','SR01',NULL,'islam',1,'A'),
(160,'X-TKJ3','TKJ','232410013','10160','AGIL','AGIL','X','R7',1,'hs160','ps160','','SR01',NULL,'islam',1,'A'),
(161,'X-TKJ3','TKJ','232410032','10161','WANDIRA','ANDIKA WANDIRA','X','R7',1,'hs161','ps161','','SR01',NULL,'islam',1,'A'),
(162,'X-TKJ3','TKJ','232410033','10162','SEPTIANI','ANDINI SEPTIANI','X','R7',1,'hs162','ps162','','SR01',NULL,'islam',1,'A'),
(163,'X-TKJ3','TKJ','232410272','10163','MUSLIMATUL','ANISA MUSLIMATUL KHERIYAH','X','R7',1,'hs163','ps163','','SR01',NULL,'islam',1,'A'),
(164,'X-TKJ3','TKJ','232410273','10164','HALIMATULSYADIYAH','ANITA HALIMATULSYADIYAH','X','R7',1,'hs164','ps164','','SR01',NULL,'islam',1,'A'),
(165,'X-TKJ3','TKJ','232410047','10165','FITRI','ARYANI FITRI FATIMAH','X','R7',1,'hs165','ps165','','SR01',NULL,'islam',1,'A'),
(166,'X-TKJ3','TKJ','232410048','10166','ABDILLAH','ASDI ABDILLAH','X','R7',1,'hs166','ps166','','SR01',NULL,'islam',1,'A'),
(167,'X-TKJ3','TKJ','232410045','10167','MUHAMMAD','ARYA MUHAMMAD RAMDHAN','X','R7',1,'hs167','ps167','','SR01',NULL,'islam',1,'A'),
(168,'X-TKJ3','TKJ','232410060','10168','GUSTIAN','DAFA GUSTIAN','X','R7',1,'hs168','ps168','','SR01',NULL,'islam',1,'A'),
(169,'X-TKJ3','TKJ','232410068','10169','YOGA','DENIS YOGA SUARA','X','R7',1,'hs169','ps169','','SR01',NULL,'islam',1,'A'),
(170,'X-TKJ3','TKJ','232410085','10170','DWI','FAHRIZ DWI SISWANTO','X','R7',1,'hs170','ps170','','SR01',NULL,'islam',1,'A'),
(171,'X-TKJ3','TKJ','232410087','10171','CIPTA','FAIZ CIPTA RAADHY R','X','R7',1,'hs171','ps171','','SR01',NULL,'islam',1,'A'),
(172,'X-TKJ3','TKJ','232410092','10172','NUGRAHA','FEBRI NUGRAHA AHMAD YANI','X','R7',1,'hs172','ps172','','SR01',NULL,'islam',1,'A'),
(173,'X-TKJ3','TKJ','232410093','10173','MUHAMAD','FERDI MUHAMAD GIFTARI','X','R7',1,'hs173','ps173','','SR01',NULL,'islam',1,'A'),
(174,'X-TKJ3','TKJ','232410101','10174','RIDHOANA','IDO RIDHOANA BARQI','X','R7',1,'hs174','ps174','','SR01',NULL,'islam',1,'A'),
(175,'X-TKJ3','TKJ','232410105','10175','TRIYANI','INDAH TRIYANI','X','R7',1,'hs175','ps175','','SR01',NULL,'islam',1,'A'),
(176,'X-TKJ3','TKJ','232410113','10176','NURMAYANTI','IRMA NURMAYANTI','X','R8',1,'hs176','ps176','','SR02',NULL,'islam',1,'A'),
(177,'X-TKJ3','TKJ','232410122','10177','SINTIA','JENY SINTIA AGUSTIN','X','R8',1,'hs177','ps177','','SR02',NULL,'islam',1,'A'),
(178,'X-TKJ3','TKJ','232410131','10178','SAEPUL','LULU SAEPUL MILAH','X','R8',1,'hs178','ps178','','SR02',NULL,'islam',1,'A'),
(179,'X-TKJ3','TKJ','232410132','10179','LUSI','LUSI','X','R8',1,'hs179','ps179','','SR02',NULL,'islam',1,'A'),
(180,'X-TKJ3','TKJ','232410144','10180','FAJJAR','MOCHAMAD FAJJAR NOUR FADYLAH','X','R8',1,'hs180','ps180','','SR02',NULL,'islam',1,'A'),
(181,'X-TKJ3','TKJ','232410274','10181','ARIFATUL','MOCHAMAD ARIFATUL CHOIR RAMADHAN','X','R8',1,'hs181','ps181','','SR02',NULL,'islam',1,'A'),
(182,'X-TKJ3','TKJ','232410145','10182','EVAN','MOHAMMAD EVAN INDRA MAULANA','X','R8',1,'hs182','ps182','','SR02',NULL,'islam',1,'A'),
(183,'X-TKJ3','TKJ','232410159','10183','NURUL','NABILAH NURUL AZIZAH','X','R8',1,'hs183','ps183','','SR02',NULL,'islam',1,'A'),
(184,'X-TKJ3','TKJ','232410165','10184','FITRIA','NENDEN FITRIA WULANDARI','X','R8',1,'hs184','ps184','','SR02',NULL,'islam',1,'A'),
(185,'X-TKJ3','TKJ','232410176','10185','NUR','PARHAN NUR SIDIQ','X','R8',1,'hs185','ps185','','SR02',NULL,'islam',1,'A'),
(186,'X-TKJ3','TKJ','232410192','10186','SUPRIADI','REHAN SUPRIADI','X','R8',1,'hs186','ps186','','SR02',NULL,'islam',1,'A'),
(187,'X-TKJ3','TKJ','232410193','10187','MUHAMAD','RENDI MUHAMAD SULAEMAN','X','R8',1,'hs187','ps187','','SR02',NULL,'islam',1,'A'),
(188,'X-TKJ3','TKJ','232410206','10188','MELIANA','RIFA MELIANA','X','R8',1,'hs188','ps188','','SR02',NULL,'islam',1,'A'),
(189,'X-TKJ3','TKJ','232410209','10189','ANWARI','RIFKI ANWARI','X','R8',1,'hs189','ps189','','SR02',NULL,'islam',1,'A'),
(190,'X-TKJ3','TKJ','232410224','10190','FAIRUZ','RIZKY FAIRUZ MAULANA','X','R8',1,'hs190','ps190','','SR02',NULL,'islam',1,'A'),
(191,'X-TKJ3','TKJ','232410240','10191','SILPIA','SILPIA','X','R8',1,'hs191','ps191','','SR02',NULL,'islam',1,'A'),
(192,'X-TKJ3','TKJ','232410241','10192','SITI','SISKA SITI NUR AISAH','X','R8',1,'hs192','ps192','','SR02',NULL,'islam',1,'A'),
(193,'X-TKJ3','TKJ','232410255','10193','TRIYANSAH','TRIYAN TRIYANSAH','X','R8',1,'hs193','ps193','','SR02',NULL,'islam',1,'A'),
(194,'X-TKJ3','TKJ','232410257','10194','KHOIRUNNISA','ULA KHOIRUNNISA','X','R8',1,'hs194','ps194','','SR02',NULL,'islam',1,'A'),
(195,'X-ATPH','ATPH','232410018','10195','GUNAWAN','AGUS GUNAWAN','X','R8',1,'hs195','ps195','','SR02',NULL,'islam',1,'A'),
(196,'X-ATPH','ATPH','232410075','10196','WAHIDIN','DIEN WAHIDIN','X','R8',1,'hs196','ps196','','SR02',NULL,'islam',1,'A'),
(197,'X-ATPH','ATPH','232410102','10197','MAULANA','IKBAL MAULANA','X','R8',1,'hs197','ps197','','SR02',NULL,'islam',1,'A'),
(198,'X-ATPH','ATPH','232410212','10198','BAIHAKI','RIFQI BAIHAKI','X','R8',1,'hs198','ps198','','SR02',NULL,'islam',1,'A'),
(199,'X-ATPH','ATPH','232410256','10199','RAHMAT','UJANG RAHMAT','X','R8',1,'hs199','ps199','','SR02',NULL,'islam',1,'A'),
(200,'X-AKL1','AKL','232410014','10200','NURPIJAL','AGIT NURPIJAL','X','R8',1,'hs200','ps200','','SR02',NULL,'islam',1,'A'),
(201,'X-AKL1','AKL','232410019','10201','SOHIBUL','AHMAD SOHIBUL WAFA','X','R8',1,'hs201','ps201','','SR02',NULL,'islam',1,'A'),
(202,'X-AKL1','AKL','232410072','10202','SILVIA','DEVI SILVIA SUHERLAN','X','R9',1,'hs202','ps202','','SR02',NULL,'islam',1,'A'),
(203,'X-AKL1','AKL','232410073','10203','AHDAWIAH','DEWI AHDAWIAH','X','R9',1,'hs203','ps203','','SR02',NULL,'islam',1,'A'),
(204,'X-AKL1','AKL','232410095','10204','YANI','FITRI YANI ADELIA','X','R9',1,'hs204','ps204','','SR02',NULL,'islam',1,'A'),
(205,'X-AKL1','AKL','232410111','10205','NURIA','IRA NURIA','X','R9',1,'hs205','ps205','','SR02',NULL,'islam',1,'A'),
(206,'X-AKL1','AKL','232410114','10206','NYIMAS','IRSYA NYIMAS RAHMADINA','X','R9',1,'hs206','ps206','','SR02',NULL,'islam',1,'A'),
(207,'X-AKL1','AKL','232410133','10207','INDRIANI','LUSI INDRIANI','X','R9',1,'hs207','ps207','','SR02',NULL,'islam',1,'A'),
(208,'X-AKL1','AKL','232410140','10208','MELI','MELI','X','R9',1,'hs208','ps208','','SR02',NULL,'islam',1,'A'),
(209,'X-AKL1','AKL','232410142','10209','DWI','MERCY DWI ANJANI','X','R9',1,'hs209','ps209','','SR02',NULL,'islam',1,'A'),
(210,'X-AKL1','AKL','232410160','10210','AZ','NAFISA AZ ZAHRA','X','R9',1,'hs210','ps210','','SR02',NULL,'islam',1,'A'),
(211,'X-AKL1','AKL','232410164','10211','AULIA','NAZWA AULIA','X','R9',1,'hs211','ps211','','SR02',NULL,'islam',1,'A'),
(212,'X-AKL1','AKL','232410171','10212','YULISTIANI','NORMA YULISTIANI','X','R9',1,'hs212','ps212','','SR02',NULL,'islam',1,'A'),
(213,'X-AKL1','AKL','232410172','10213','APRILIA','NOVA APRILIA RUSDIANA','X','R9',1,'hs213','ps213','','SR02',NULL,'islam',1,'A'),
(214,'X-AKL1','AKL','232410181','10214','PELANGI','PUTRI PELANGI','X','R9',1,'hs214','ps214','','SR02',NULL,'islam',1,'A'),
(215,'X-AKL1','AKL','232410195','10215','NURHAYATI','RENI NURHAYATI','X','R9',1,'hs215','ps215','','SR02',NULL,'islam',1,'A'),
(216,'X-AKL1','AKL','232410198','10216','APRILIA','REVA APRILIA NURBAYANTI','X','R9',1,'hs216','ps216','','SR02',NULL,'islam',1,'A'),
(217,'X-AKL1','AKL','232410201','10217','JULIANTI','REVI JULIANTI','X','R9',1,'hs217','ps217','','SR02',NULL,'islam',1,'A'),
(218,'X-AKL1','AKL','232410215','10218','RIMA','RIMA','X','R9',1,'hs218','ps218','','SR02',NULL,'islam',1,'A'),
(219,'X-AKL1','AKL','232410227','10219','NUR','SALMA NUR LAILA','X','R9',1,'hs219','ps219','','SR02',NULL,'islam',1,'A'),
(220,'X-AKL1','AKL','232410228','10220','PUTRIA','SALMA PUTRIA HANDIYANA','X','R9',1,'hs220','ps220','','SR02',NULL,'islam',1,'A'),
(221,'X-AKL1','AKL','232410230','10221','SITI','SALSA SITI SEPTIANI','X','R9',1,'hs221','ps221','','SR02',NULL,'islam',1,'A'),
(222,'X-AKL1','AKL','232410235','10222','GUSTINA','SASTIA GUSTINA RAHAYU','X','R9',1,'hs222','ps222','','SR02',NULL,'islam',1,'A'),
(223,'X-AKL1','AKL','232410238','10223','SRI','SERLY SRI AGUSTIN ','X','R9',1,'hs223','ps223','','SR02',NULL,'islam',1,'A'),
(224,'X-AKL1','AKL','232410246','10224','MAULIDA','SUCI MAULIDA NUROHMAH','X','R9',1,'hs224','ps224','','SR02',NULL,'islam',1,'A'),
(225,'X-AKL1','AKL','232410253','10225','PERMATA','TITA PERMATA','X','R9',1,'hs225','ps225','','SR02',NULL,'islam',1,'A'),
(226,'X-AKL1','AKL','232410258','10226','NURAENI','WANDA NURAENI','X','R9',1,'hs226','ps226','','SR02',NULL,'islam',1,'A'),
(227,'X-AKL2','AKL','232410027','10227','PUTRI','ALYA PUTRI UTAMI','X','R10',1,'hs227','ps227','','SR02',NULL,'islam',1,'A'),
(228,'X-AKL2','AKL','232410281','10228','MAULIDIA','CHELSI MAULIDIA','X','R10',1,'hs228','ps228','','SR02',NULL,'islam',1,'A'),
(229,'X-AKL2','AKL','232410059','10229','PERMATA','CITRA PERMATA DEWI','X','R10',1,'hs229','ps229','','SR02',NULL,'islam',1,'A'),
(230,'X-AKL2','AKL','232410076','10230','CAHAYA','DINDA CAHAYA LESTARI','X','R10',1,'hs230','ps230','','SR02',NULL,'islam',1,'A'),
(231,'X-AKL2','AKL','232410080','10231','AYU','ELSA AYU LESTARI','X','R10',1,'hs231','ps231','','SR02',NULL,'islam',1,'A'),
(232,'X-AKL2','AKL','232410100','10232','AULIA','IBNA AULIA NABIL','X','R10',1,'hs232','ps232','','SR02',NULL,'islam',1,'A'),
(233,'X-AKL2','AKL','232410104','10233','LEVINA','INDA LEVINA','X','R10',1,'hs233','ps233','','SR02',NULL,'islam',1,'A'),
(234,'X-AKL2','AKL','232410106','10234','NURDIANYANTI','INDRI NURDIANYANTI','X','R10',1,'hs234','ps234','','SR02',NULL,'islam',1,'A'),
(235,'X-AKL2','AKL','232410115','10235','APRIANI','ISPI APRIANI','X','R10',1,'hs235','ps235','','SR02',NULL,'islam',1,'A'),
(236,'X-AKL2','AKL','232410117','10236','PUTRI','ISYA PUTRI RAMADANI','X','R10',1,'hs236','ps236','','SR02',NULL,'islam',1,'A'),
(237,'X-AKL2','AKL','232410126','10237','APRIYANI','KISYE APRIYANI','X','R10',1,'hs237','ps237','','SR02',NULL,'islam',1,'A'),
(238,'X-AKL2','AKL','232410134','10238','ALFIAH','LUTFHI ALFIAH ','X','R10',1,'hs238','ps238','','SR02',NULL,'islam',1,'A'),
(239,'X-AKL2','AKL','232410139','10239','SUCI','MELATI SUCI LESTARI','X','R10',1,'hs239','ps239','','SR02',NULL,'islam',1,'A'),
(240,'X-AKL2','AKL','232410158','10240','SYAFIRA','NABILA SYAFIRA','X','R10',1,'hs240','ps240','','SR02',NULL,'islam',1,'A'),
(241,'X-AKL2','AKL','232410161','10241','NURUL','NAILAH NURUL MAJIDAH','X','R10',1,'hs241','ps241','','SR02',NULL,'islam',1,'A'),
(242,'X-AKL2','AKL','232410285','10242','SRI','NENG SRI NURHALIMAH','X','R10',1,'hs242','ps242','','SR02',NULL,'islam',1,'A'),
(243,'X-AKL2','AKL','232410167','10243','KHOERUNNISA','NEVA KHOERUNNISA','X','R10',1,'hs243','ps243','','SR02',NULL,'islam',1,'A'),
(244,'X-AKL2','AKL','232410179','10244','ADRIYANTI','PINA ADRIYANTI','X','R10',1,'hs244','ps244','','SR02',NULL,'islam',1,'A'),
(245,'X-AKL2','AKL','232410199','10245','SARIPATUN','REVA SARIPATUN NISA','X','R10',1,'hs245','ps245','','SR02',NULL,'islam',1,'A'),
(246,'X-AKL2','AKL','232410200','10246','AL-FALAH','REVALINA AL-FALAH','X','R10',1,'hs246','ps246','','SR02',NULL,'islam',1,'A'),
(247,'X-AKL2','AKL','232410221','10247','TRI','RISTI TRI MULYANI','X','R10',1,'hs247','ps247','','SR02',NULL,'islam',1,'A'),
(248,'X-AKL2','AKL','232410232','10248','SAPTANI','SALWA SAPTANI DEWI','X','R10',1,'hs248','ps248','','SR02',NULL,'islam',1,'A'),
(249,'X-AKL2','AKL','232410233','10249','SANTI','SANTI','X','R10',1,'hs249','ps249','','SR02',NULL,'islam',1,'A'),
(250,'X-AKL2','AKL','232410239','10250','NADIA','SHERLY NADIA ANISYA','X','R10',1,'hs250','ps250','','SR02',NULL,'islam',1,'A'),
(251,'X-AKL2','AKL','232410242','10251','MAULIDA','SITI MAULIDA RAHMAWATI','X','R10',1,'hs251','ps251','','SR02',NULL,'islam',1,'A'),
(252,'X-AKL2','AKL','232410245','10252','NOVITA','SRI NOVITA','X','R11',1,'hs252','ps252','','SR02',NULL,'islam',1,'A'),
(253,'X-AKL2','AKL','232410248','10253','RIFATUL','SYFA RIFATUL MAHMUDAH','X','R11',1,'hs253','ps253','','SR02',NULL,'islam',1,'A'),
(254,'X-AKL2','AKL','232410250','10254','TRI','TIA TRI RAMDANI','X','R11',1,'hs254','ps254','','SR02',NULL,'islam',1,'A'),
(255,'X-AKL2','AKL','232410262','10255','ADIRIANTI','WINA ADIRIANTI','X','R11',1,'hs255','ps255','','SR02',NULL,'islam',1,'A'),
(256,'X-AKL2','AKL','232410266','10256','YULI','YULI','X','R11',1,'hs256','ps256','','SR02',NULL,'islam',1,'A'),
(257,'X-DKV','DKV','232410023','10257','HIDAYATI','ALISYA HIDAYATI SYARIFAH','X','R11',1,'hs257','ps257','','SR02',NULL,'islam',1,'A'),
(258,'X-DKV','DKV','232410053','10258','ANJANI','AZQIA ANJANI RACHMAN','X','R11',1,'hs258','ps258','','SR02',NULL,'islam',1,'A'),
(259,'X-DKV','DKV','232410057','10259','AZTER','CINTA AZTER RALITA','X','R11',1,'hs259','ps259','','SR02',NULL,'islam',1,'A'),
(260,'X-DKV','DKV','232410058','10260','RUSMIATI','CINTA RUSMIATI','X','R11',1,'hs260','ps260','','SR02',NULL,'islam',1,'A'),
(261,'X-DKV','DKV','232410078','10261','ARIANTI','DONITA ARIANTI','X','R11',1,'hs261','ps261','','SR02',NULL,'islam',1,'A'),
(262,'X-DKV','DKV','232410081','10262','SHEVIRA','ELSA SHEVIRA','X','R11',1,'hs262','ps262','','SR02',NULL,'islam',1,'A'),
(263,'X-DKV','DKV','232410099','10263','ALIFA','HASNA ALIFA DIFRANI','X','R11',1,'hs263','ps263','','SR02',NULL,'islam',1,'A'),
(264,'X-DKV','DKV','232410129','10264','ZAHRA','LIDIYA ZAHRA APRILLIANI','X','R11',1,'hs264','ps264','','SR02',NULL,'islam',1,'A'),
(265,'X-DKV','DKV','232410163','10265','DEWI','NANDA DEWI PUSPITASARI','X','R11',1,'hs265','ps265','','SR02',NULL,'islam',1,'A'),
(266,'X-DKV','DKV','232410271','10266','SRI','NAYLA SRI','X','R11',1,'hs266','ps266','','SR02',NULL,'islam',1,'A'),
(267,'X-DKV','DKV','232410197','10267','FITRI','RESTU FITRI LESTARI','X','R11',1,'hs267','ps267','','SR02',NULL,'islam',1,'A'),
(268,'X-DKV','DKV','232410226','10268','NAZWA','SAFINA NAZWA LESTARI','X','R11',1,'hs268','ps268','','SR02',NULL,'islam',1,'A'),
(269,'X-DKV','DKV','232410229','10269','PUTRI','SALSA PUTRI HIDAYAT','X','R11',1,'hs269','ps269','','SR02',NULL,'islam',1,'A'),
(270,'X-DKV','DKV','232410276','10270','APRILIANI','SILVIA APRILIANI DWI LESTARI','X','R11',1,'hs270','ps270','','SR02',NULL,'islam',1,'A'),
(271,'X-DKV','DKV','232410244','10271','SRI','SITI SRI RAHMAWATI','X','R11',1,'hs271','ps271','','SR02',NULL,'islam',1,'A'),
(272,'X-DKV','DKV','232410275','10272','APRILIANI','TALISA APRILIANI','X','R11',1,'hs272','ps272','','SR02',NULL,'islam',1,'A'),
(273,'X-DKV','DKV','232410252','10273','SITI','TIARA SITI RODIYAH','X','R11',1,'hs273','ps273','','SR02',NULL,'islam',1,'A'),
(274,'X-DKV','DKV','232410254','10274','INDRIYANI','TRI INDRIYANI','X','R11',1,'hs274','ps274','','SR02',NULL,'islam',1,'A'),
(275,'X-DKV','DKV','232410268','10275','RAMADAN','ZIDAN RAMADAN','X','R11',1,'hs275','ps275','','SR02',NULL,'islam',1,'A'),
(276,'X-DKV','DKV','232410270','10276','RAIHAN','ZULFAN RAIHAN KAMAL','X','R11',1,'hs276','ps276','','SR02',NULL,'islam',1,'A'),
(277,'XI-TKRO1','TKRO','222310001','11001','ARSYAD','ADAD ARSYAD','XI','R1',2,'hs277','ps277','','SR01',NULL,'islam',1,'A'),
(278,'XI-TKRO1','TKRO','222310004','11002','PERMANA','ADIT PERMANA','XI','R1',2,'hs278','ps278','','SR01',NULL,'islam',1,'A'),
(279,'XI-TKRO1','TKRO','222310262','11003','ZAELANI','AHMAD ZAELANI NUR FADHILAH','XI','R1',2,'hs279','ps279','','SR01',NULL,'islam',1,'A'),
(280,'XI-TKRO1','TKRO','222310013','11004','SINDI','AJENG SINDI','XI','R1',2,'hs280','ps280','','SR01',NULL,'islam',1,'A'),
(281,'XI-TKRO1','TKRO','222310025','11005','MUHAMAD','ANDIKA MUHAMAD RIZKI','XI','R1',2,'hs281','ps281','','SR01',NULL,'islam',1,'A'),
(282,'XI-TKRO1','TKRO','222310028','11006','HERMAWAN','ANGGA HERMAWAN','XI','R1',2,'hs282','ps282','','SR01',NULL,'islam',1,'A'),
(283,'XI-TKRO1','TKRO','222310035','11007','SATRIA','ARYA SATRIA MULYADI','XI','R1',2,'hs283','ps283','','SR01',NULL,'islam',1,'A'),
(284,'XI-TKRO1','TKRO','222310043','11008','KUSUMAH','BILQI KUSUMAH DWI PUTRA','XI','R1',2,'hs284','ps284','','SR01',NULL,'islam',1,'A'),
(285,'XI-TKRO1','TKRO','222310057','11009','SOMANTRI','DEDE SOMANTRI','XI','R1',2,'hs285','ps285','','SR01',NULL,'islam',1,'A'),
(286,'XI-TKRO1','TKRO','222310065','11010','SAPTIA','DERIS SAPTIA ANUGERAH','XI','R1',2,'hs286','ps286','','SR01',NULL,'islam',1,'A'),
(287,'XI-TKRO1','TKRO','222310068','11011','REDIAN','DEVIN REDIAN ALFARIZ','XI','R1',2,'hs287','ps287','','SR01',NULL,'islam',1,'A'),
(288,'XI-TKRO1','TKRO','222310078','11012','SITI','ENOK SITI ARYANTI','XI','R1',2,'hs288','ps288','','SR01',NULL,'islam',1,'A'),
(289,'XI-TKRO1','TKRO','222310079','11013','RAMDAN','EVAN RAMDAN ','XI','R1',2,'hs289','ps289','','SR01',NULL,'islam',1,'A'),
(290,'XI-TKRO1','TKRO','222310080','11014','ARDIANSAH','FAJRI ARDIANSAH ','XI','R1',2,'hs290','ps290','','SR01',NULL,'islam',1,'A'),
(291,'XI-TKRO1','TKRO','222310089','11015','MARSAPSAL','GANES MARSAPSAL','XI','R1',2,'hs291','ps291','','SR01',NULL,'islam',1,'A'),
(292,'XI-TKRO1','TKRO','222310256','11016','HERNAWAN','HENDRI HERNAWAN ','XI','R1',2,'hs292','ps292','','SR01',NULL,'islam',1,'A'),
(293,'XI-TKRO1','TKRO','222310096','11017','HERDIANSAH','HERU HERDIANSAH','XI','R1',2,'hs293','ps293','','SR01',NULL,'islam',1,'A'),
(294,'XI-TKRO1','TKRO','222310111','11018','MULYANA','JAJANG MULYANA','XI','R1',2,'hs294','ps294','','SR01',NULL,'islam',1,'A'),
(295,'XI-TKRO1','TKRO','222310120','11019','HIDAYAT','KIRAN HIDAYAT','XI','R1',2,'hs295','ps295','','SR01',NULL,'islam',1,'A'),
(296,'XI-TKRO1','TKRO','222310130','11020','RIZKI','M RIZKI NUGRAHA','XI','R1',2,'hs296','ps296','','SR01',NULL,'islam',1,'A'),
(297,'XI-TKRO1','TKRO','222310140','11021','FIRZI','MUHAMAD FIRZI BADILLAH','XI','R1',2,'hs297','ps297','','SR01',NULL,'islam',1,'A'),
(298,'XI-TKRO1','TKRO','222310143','11022','RIJKI','MUHAMAD RIJKI RAMDANI','XI','R1',2,'hs298','ps298','','SR01',NULL,'islam',1,'A'),
(299,'XI-TKRO1','TKRO','222310145','11023','RIZKI','MUHAMAD RIZKI','XI','R1',2,'hs299','ps299','','SR01',NULL,'islam',1,'A'),
(300,'XI-TKRO1','TKRO','222310253','11024','ILHAM','MUHAMMAD ILHAM NAJA IBNUSINA','XI','R1',2,'hs300','ps300','','SR01',NULL,'islam',1,'A'),
(301,'XI-TKRO1','TKRO','222310153','11025','SULTAN','MUHAMMAD SULTAN HUSULAIL','XI','R2',2,'hs301','ps301','','SR01',NULL,'islam',1,'A'),
(302,'XI-TKRO1','TKRO','222310163','11026','MAOLANA','PAJAL MAOLANA','XI','R2',2,'hs302','ps302','','SR01',NULL,'islam',1,'A'),
(303,'XI-TKRO1','TKRO','222310172','11027','APRIANSYAH','RAKA APRIANSYAH ISMAIL','XI','R2',2,'hs303','ps303','','SR01',NULL,'islam',1,'A'),
(304,'XI-TKRO1','TKRO','222310252','11028','ZAIDAN','RIDHO ZAIDAN RAMADHAN','XI','R2',2,'hs304','ps304','','SR01',NULL,'islam',1,'A'),
(305,'XI-TKRO1','TKRO','222310189','11029','SEPTIAN','RIFAL SEPTIAN ','XI','R2',2,'hs305','ps305','','SR01',NULL,'islam',1,'A'),
(306,'XI-TKRO1','TKRO','222310224','11030','ALFARIZY','TONI ALFARIZY','XI','R2',2,'hs306','ps306','','SR01',NULL,'islam',1,'A'),
(307,'XI-TKRO1','TKRO','222310245','11031','NURZALALUDIN','ZAMAL NURZALALUDIN','XI','R2',2,'hs307','ps307','','SR01',NULL,'islam',1,'A'),
(308,'XI-TKRO1','TKRO','222310003','11032','SUPRIADI','ADI SUPRIADI','XI','R2',2,'hs308','ps308','','SR01',NULL,'islam',1,'A'),
(309,'XI-TKRO1','TKRO','222310009','11033','FAUZI','AHMAD FAUZI','XI','R2',2,'hs309','ps309','','SR01',NULL,'islam',1,'A'),
(310,'XI-TKRO1','TKRO','222310015','11034','MUNANDAR','ALDI MUNANDAR','XI','R2',2,'hs310','ps310','','SR01',NULL,'islam',1,'A'),
(311,'XI-TKRO1','TKRO','222310019','11035','SHOVA','ALI SHOVA JANATULUL MAWA','XI','R2',2,'hs311','ps311','','SR01',NULL,'islam',1,'A'),
(312,'XI-TKRO1','TKRO','222310027','11036','NUR','ANDRI NUR SAMSI','XI','R2',2,'hs312','ps312','','SR01',NULL,'islam',1,'A'),
(313,'XI-TKRO1','TKRO','222310031','11037','RIYADI','ARDI RIYADI','XI','R2',2,'hs313','ps313','','SR01',NULL,'islam',1,'A'),
(314,'XI-TKRO1','TKRO','222310034','11038','SAID','ASANI SAID MUHAMAD ARYANI','XI','R2',2,'hs314','ps314','','SR01',NULL,'islam',1,'A'),
(315,'XI-TKRO1','TKRO','222310049','11039','SETIAWAN','DADAN SETIAWAN','XI','R2',2,'hs315','ps315','','SR01',NULL,'islam',1,'A'),
(316,'XI-TKRO1','TKRO','222310062','11040','SHAH','DENAZ SHAH ZAHAN','XI','R2',2,'hs316','ps316','','SR01',NULL,'islam',1,'A'),
(317,'XI-TKRO1','TKRO','222310066','11041','JULIANTI','DESTI JULIANTI','XI','R2',2,'hs317','ps317','','SR01',NULL,'islam',1,'A'),
(318,'XI-TKRO1','TKRO','222310076','11042','MARDIANSAH','ELSAN MARDIANSAH','XI','R2',2,'hs318','ps318','','SR01',NULL,'islam',1,'A'),
(319,'XI-TKRO1','TKRO','222310090','11043','MUHAMMAD','GAN-GAN MUHAMMAD FAUJAN','XI','R2',2,'hs319','ps319','','SR01',NULL,'islam',1,'A'),
(320,'XI-TKRO1','TKRO','222310097','11044','SOLIHAN','IDHAN SOLIHAN AKBAR','XI','R2',2,'hs320','ps320','','SR01',NULL,'islam',1,'A'),
(321,'XI-TKRO1','TKRO','222310110','11045','JAENUDIN','JAJANG JAENUDIN','XI','R2',2,'hs321','ps321','','SR01',NULL,'islam',1,'A'),
(322,'XI-TKRO1','TKRO','222310115','11046','KAMALUDIN','KAMALUDIN','XI','R2',2,'hs322','ps322','','SR01',NULL,'islam',1,'A'),
(323,'XI-TKRO1','TKRO','222310141','11047','REFI','MUHAMAD REFI RAMDANI','XI','R2',2,'hs323','ps323','','SR01',NULL,'islam',1,'A'),
(324,'XI-TKRO1','TKRO','222310144','11048','RISWA','MUHAMAD RISWA MAULANA','XI','R2',2,'hs324','ps324','','SR01',NULL,'islam',1,'A'),
(325,'XI-TKRO1','TKRO','222310146','11049','RIZKI','MUHAMAD RIZKI PADLUROHMAN','XI','R3',2,'hs325','ps325','','SR01',NULL,'islam',1,'A'),
(326,'XI-TKRO1','TKRO','222310149','11050','FARID','MUHAMAD FARID HAMDANI','XI','R3',2,'hs326','ps326','','SR01',NULL,'islam',1,'A'),
(327,'XI-TKRO1','TKRO','222310162','11051','CANDRA','NOVAL CANDRA WIJAYA SETIAWAN','XI','R3',2,'hs327','ps327','','SR01',NULL,'islam',1,'A'),
(328,'XI-TKRO1','TKRO','222310165','11052','PERMANA','PANJI PERMANA','XI','R3',2,'hs328','ps328','','SR01',NULL,'islam',1,'A'),
(329,'XI-TKRO1','TKRO','222310259','11053','PRATAMA','REHAN PRATAMA PUTRA','XI','R3',2,'hs329','ps329','','SR01',NULL,'islam',1,'A'),
(330,'XI-TKRO1','TKRO','222310183','11054','SEPTIADI','RIAN SEPTIADI ','XI','R3',2,'hs330','ps330','','SR01',NULL,'islam',1,'A'),
(331,'XI-TKRO1','TKRO','222310200','11055','NURAMDANI','RIZKI NURAMDANI','XI','R3',2,'hs331','ps331','','SR01',NULL,'islam',1,'A'),
(332,'XI-TKRO1','TKRO','222310202','11056','YUSUP','RIZKI YUSUP','XI','R3',2,'hs332','ps332','','SR01',NULL,'islam',1,'A'),
(333,'XI-TKRO1','TKRO','222310208','11057','RAMADANI','SANDRA RAMADANI','XI','R3',2,'hs333','ps333','','SR01',NULL,'islam',1,'A'),
(334,'XI-TKRO1','TKRO','222310225','11058','HAMDAN','UJANG HAMDAN','XI','R3',2,'hs334','ps334','','SR01',NULL,'islam',1,'A'),
(335,'XI-TKRO1','TKRO','222310230','11059','WARISMAL','WARISMAL','XI','R3',2,'hs335','ps335','','SR01',NULL,'islam',1,'A'),
(336,'XI-TKRO1','TKRO','222310239','11060','YUKI','YUKI','XI','R3',2,'hs336','ps336','','SR01',NULL,'islam',1,'A'),
(337,'XI-TKRO1','TKRO','222310246','11061','ZAKARYA','ZIA ZAKARYA','XI','R3',2,'hs337','ps337','','SR01',NULL,'islam',1,'A'),
(338,'XI-TKJ1','TKJ','222310012','11062','PUTRI','AINI PUTRI FAUJAN','XI','R3',2,'hs338','ps338','','SR01',NULL,'islam',1,'A'),
(339,'XI-TKJ1','TKJ','222310014','11063','AKBAR','AKBAR','XI','R3',2,'hs339','ps339','','SR01',NULL,'islam',1,'A'),
(340,'XI-TKJ1','TKJ','222310032','11064','NURWANDA','ARIO NURWANDA','XI','R3',2,'hs340','ps340','','SR01',NULL,'islam',1,'A'),
(341,'XI-TKJ1','TKJ','222310033','11065','ISKANDAR','ARIP ISKANDAR ROSADI','XI','R3',2,'hs341','ps341','','SR01',NULL,'islam',1,'A'),
(342,'XI-TKJ1','TKJ','222310054','11066','AMILIYA','DEA AMILIYA WIDIYASARI','XI','R3',2,'hs342','ps342','','SR01',NULL,'islam',1,'A'),
(343,'XI-TKJ1','TKJ','222310058','11067','RUSTANDI','DEKA RUSTANDI','XI','R3',2,'hs343','ps343','','SR01',NULL,'islam',1,'A'),
(344,'XI-TKJ1','TKJ','222310070','11068','HERDIYANA','DIDA HERDIYANA','XI','R3',2,'hs344','ps344','','SR01',NULL,'islam',1,'A'),
(345,'XI-TKJ1','TKJ','222310071','11069','ARYANA','DIKA ARYANA','XI','R3',2,'hs345','ps345','','SR01',NULL,'islam',1,'A'),
(346,'XI-TKJ1','TKJ','222310081','11070','ROSYANA','FALOMA ROSYANA FITRI','XI','R3',2,'hs346','ps346','','SR01',NULL,'islam',1,'A'),
(347,'XI-TKJ1','TKJ','222310087','11071','NURHASAN','FIKY NURHASAN','XI','R3',2,'hs347','ps347','','SR01',NULL,'islam',1,'A'),
(348,'XI-TKJ1','TKJ','222310091','11072','NUR','GEA NUR APRIANI','XI','R3',2,'hs348','ps348','','SR01',NULL,'islam',1,'A'),
(349,'XI-TKJ1','TKJ','222310093','11073','FAUZIAH','HANA FAUZIAH','XI','R4',2,'hs349','ps349','','SR01',NULL,'islam',1,'A'),
(350,'XI-TKJ1','TKJ','222310102','11074','PUSPITASARI','INDAH PUSPITASARI','XI','R4',2,'hs350','ps350','','SR01',NULL,'islam',1,'A'),
(351,'XI-TKJ1','TKJ','222310107','11075','PERMATA','INTAN PERMATA','XI','R4',2,'hs351','ps351','','SR01',NULL,'islam',1,'A'),
(352,'XI-TKJ1','TKJ','222310116','11076','MUNIR','KAMIL MUNIR RAMADHAN','XI','R4',2,'hs352','ps352','','SR01',NULL,'islam',1,'A'),
(353,'XI-TKJ1','TKJ','222310124','11077','SEPTIANI','LENI SEPTIANI','XI','R4',2,'hs353','ps353','','SR01',NULL,'islam',1,'A'),
(354,'XI-TKJ1','TKJ','222310129','11078','AZIZ','LUTFI AZIZ MAULANA','XI','R4',2,'hs354','ps354','','SR01',NULL,'islam',1,'A'),
(355,'XI-TKJ1','TKJ','222310132','11079','VITALOKA','MEGA VITALOKA PRATIWI SANTOSA','XI','R4',2,'hs355','ps355','','SR01',NULL,'islam',1,'A'),
(356,'XI-TKJ1','TKJ','222310147','11080','AGANDA','MUHAMMAD AGANDA SANI','XI','R4',2,'hs356','ps356','','SR01',NULL,'islam',1,'A'),
(357,'XI-TKJ1','TKJ','222310150','11081','NAUFAL','MUHAMMAD NAUFAL RAHAYU PUTRA','XI','R4',2,'hs357','ps357','','SR01',NULL,'islam',1,'A'),
(358,'XI-TKJ1','TKJ','222310151','11082','RAIHAN','MUHAMMAD RAIHAN NURZAMAN','XI','R4',2,'hs358','ps358','','SR01',NULL,'islam',1,'A'),
(359,'XI-TKJ1','TKJ','222310173','11083','ANTONI','RANGGA ANTONI','XI','R4',2,'hs359','ps359','','SR01',NULL,'islam',1,'A'),
(360,'XI-TKJ1','TKJ','222310190','11084','PERMANA','RIKI PERMANA','XI','R4',2,'hs360','ps360','','SR01',NULL,'islam',1,'A'),
(361,'XI-TKJ1','TKJ','222310194','11085','ROSIYANI','RISA ROSIYANI','XI','R4',2,'hs361','ps361','','SR01',NULL,'islam',1,'A'),
(362,'XI-TKJ1','TKJ','222310196','11086','SITI','RISDA SITI NURWAHIDAH','XI','R4',2,'hs362','ps362','','SR01',NULL,'islam',1,'A'),
(363,'XI-TKJ1','TKJ','222310197','11087','NAZARUDIN','RIZAL NAZARUDIN ','XI','R4',2,'hs363','ps363','','SR01',NULL,'islam',1,'A'),
(364,'XI-TKJ1','TKJ','222310254','11088','SALSABILA','SHEIKA SALSABILA PERMANA','XI','R4',2,'hs364','ps364','','SR01',NULL,'islam',1,'A'),
(365,'XI-TKJ1','TKJ','222310218','11089','AZRIL','SITI AZRIL PATIMAH','XI','R4',2,'hs365','ps365','','SR01',NULL,'islam',1,'A'),
(366,'XI-TKJ1','TKJ','222310220','11090','SITI','SRI SITI MARYAM','XI','R4',2,'hs366','ps366','','SR01',NULL,'islam',1,'A'),
(367,'XI-TKJ1','TKJ','222310221','11091','MAHARANI','SUCI MAHARANI','XI','R4',2,'hs367','ps367','','SR01',NULL,'islam',1,'A'),
(368,'XI-TKJ1','TKJ','222310238','11092','SEPTI','YEVA SEPTI NURSYAMSIAH','XI','R4',2,'hs368','ps368','','SR01',NULL,'islam',1,'A'),
(369,'XI-TKJ1','TKJ','222310243','11093','HAPITRI','ZAHRA HAPITRI MULIKA','XI','R4',2,'hs369','ps369','','SR01',NULL,'islam',1,'A'),
(370,'XI-TKJ2','TKJ','222310008','11094','ARDIANSAH','AHMAD ARDIANSAH','XI','R4',2,'hs370','ps370','','SR01',NULL,'islam',1,'A'),
(371,'XI-TKJ2','TKJ','222310017','11095','PUSPITA','ALFIN PUSPITA DEWI','XI','R4',2,'hs371','ps371','','SR01',NULL,'islam',1,'A'),
(372,'XI-TKJ2','TKJ','222310018','11096','AMADIN','ALI AMADIN TAUPIK HIDAYAT','XI','R4',2,'hs372','ps372','','SR01',NULL,'islam',1,'A'),
(373,'XI-TKJ2','TKJ','222310036','11097','HERAWATI','ARYANI HERAWATI MULYADI','XI','R5',2,'hs373','ps373','','SR01',NULL,'islam',1,'A'),
(374,'XI-TKJ2','TKJ','222310037','11098','SITI','AULIA SITI SOFIA','XI','R5',2,'hs374','ps374','','SR01',NULL,'islam',1,'A'),
(375,'XI-TKJ2','TKJ','222310041','11099','NUGRAHA','BANI NUGRAHA','XI','R5',2,'hs375','ps375','','SR01',NULL,'islam',1,'A'),
(376,'XI-TKJ2','TKJ','222310045','11100','CANDRA','CANDRA','XI','R5',2,'hs376','ps376','','SR01',NULL,'islam',1,'A'),
(377,'XI-TKJ2','TKJ','222310046','11101','MAHAVIRA','CANTRIKA MAHAVIRA AULIANI DARWIN','XI','R5',2,'hs377','ps377','','SR01',NULL,'islam',1,'A'),
(378,'XI-TKJ2','TKJ','222310047','11102','SALSAMITA','CELSA SALSAMITA','XI','R5',2,'hs378','ps378','','SR01',NULL,'islam',1,'A'),
(379,'XI-TKJ2','TKJ','222310048','11103','ANDIYA','CINDI ANDIYA ZAHRA','XI','R5',2,'hs379','ps379','','SR01',NULL,'islam',1,'A'),
(380,'XI-TKJ2','TKJ','222310050','11104','SETIAWAN','DAFA SETIAWAN','XI','R5',2,'hs380','ps380','','SR01',NULL,'islam',1,'A'),
(381,'XI-TKJ2','TKJ','222310053','11105','AGUSTIA','DAVINA AGUSTIA','XI','R5',2,'hs381','ps381','','SR01',NULL,'islam',1,'A'),
(382,'XI-TKJ2','TKJ','222310064','11106','DERA','DERA','XI','R5',2,'hs382','ps382','','SR01',NULL,'islam',1,'A'),
(383,'XI-TKJ2','TKJ','222310073','11107','SETIAWAN','DIMAS SETIAWAN','XI','R5',2,'hs383','ps383','','SR01',NULL,'islam',1,'A'),
(384,'XI-TKJ2','TKJ','222310083','11108','RAHMAN','FAUZAN RAHMAN','XI','R5',2,'hs384','ps384','','SR01',NULL,'islam',1,'A'),
(385,'XI-TKJ2','TKJ','222310099','11109','SYAIDAH','IIS SYAIDAH','XI','R5',2,'hs385','ps385','','SR01',NULL,'islam',1,'A'),
(386,'XI-TKJ2','TKJ','222310108','11110','SAPARUDIN','IRPAN SAPARUDIN','XI','R5',2,'hs386','ps386','','SR01',NULL,'islam',1,'A'),
(387,'XI-TKJ2','TKJ','222310118','11111','DIRGANTARA','KEUKEU DIRGANTARA','XI','R5',2,'hs387','ps387','','SR01',NULL,'islam',1,'A'),
(388,'XI-TKJ2','TKJ','222310134','11112','MELISA','MELISA ','XI','R5',2,'hs388','ps388','','SR01',NULL,'islam',1,'A'),
(389,'XI-TKJ2','TKJ','222310138','11113','ALSYFA','MUHAMAD ALSYFA ILYAS MAULANA','XI','R5',2,'hs389','ps389','','SR01',NULL,'islam',1,'A'),
(390,'XI-TKJ2','TKJ','222310142','11114','RIJAL','MUHAMAD RIJAL ROSADI','XI','R5',2,'hs390','ps390','','SR01',NULL,'islam',1,'A'),
(391,'XI-TKJ2','TKJ','222310148','11115','ALIEF','MUHAMMAD ALIEF RAHMAN','XI','R5',2,'hs391','ps391','','SR01',NULL,'islam',1,'A'),
(392,'XI-TKJ2','TKJ','222310157','11116','MANDASARI','NASYWA MANDASARI','XI','R5',2,'hs392','ps392','','SR01',NULL,'islam',1,'A'),
(393,'XI-TKJ2','TKJ','222310169','11117','NURSIPA','PITRI NURSIPA','XI','R5',2,'hs393','ps393','','SR01',NULL,'islam',1,'A'),
(394,'XI-TKJ2','TKJ','222310171','11118','FATRAGAMA','RADIT FATRAGAMA','XI','R5',2,'hs394','ps394','','SR01',NULL,'islam',1,'A'),
(395,'XI-TKJ2','TKJ','222310195','11119','SARI','RISA SARI SULASTRI ','XI','R5',2,'hs395','ps395','','SR01',NULL,'islam',1,'A'),
(396,'XI-TKJ2','TKJ','222310203','11120','EKA','RIZWAN EKA PRASETIA','XI','R5',2,'hs396','ps396','','SR01',NULL,'islam',1,'A'),
(397,'XI-TKJ2','TKJ','222310206','11121','SALSA','SALSA','XI','R6',2,'hs397','ps397','','SR01',NULL,'islam',1,'A'),
(398,'XI-TKJ2','TKJ','222310210','11122','SANTI','SANTI','XI','R6',2,'hs398','ps398','','SR01',NULL,'islam',1,'A'),
(399,'XI-TKJ2','TKJ','222310226','11123','AMELIA','VERA AMELIA ','XI','R6',2,'hs399','ps399','','SR01',NULL,'islam',1,'A'),
(400,'XI-TKJ2','TKJ','222310227','11124','FEBRIANTI','VHINA FEBRIANTI','XI','R6',2,'hs400','ps400','','SR01',NULL,'islam',1,'A'),
(401,'XI-TKJ2','TKJ','222310258','11125','WIDIYANTI','YESA WIDIYANTI','XI','R6',2,'hs401','ps401','','SR01',NULL,'islam',1,'A'),
(402,'XI-TKJ2','TKJ','222310247','11126','RIKZA','ZIDAN RIKZA AMICK','XI','R6',2,'hs402','ps402','','SR01',NULL,'islam',1,'A'),
(403,'XI-TKJ3','TKJ','222310005','11127','SAPUTRA','ADITYA SAPUTRA','XI','R6',2,'hs403','ps403','','SR01',NULL,'islam',1,'A'),
(404,'XI-TKJ3','TKJ','222310006','11128','GUSTIAWAN','AGUS GUSTIAWAN','XI','R6',2,'hs404','ps404','','SR01',NULL,'islam',1,'A'),
(405,'XI-TKJ3','TKJ','222310007','11129','RAMDANI','AGUS RAMDANI','XI','R6',2,'hs405','ps405','','SR01',NULL,'islam',1,'A'),
(406,'XI-TKJ3','TKJ','222310011','11130','SITI','AI SITI AISYAH','XI','R6',2,'hs406','ps406','','SR01',NULL,'islam',1,'A'),
(407,'XI-TKJ3','TKJ','222310022','11131','AMELIA','AMELIA','XI','R6',2,'hs407','ps407','','SR01',NULL,'islam',1,'A'),
(408,'XI-TKJ3','TKJ','222310026','11132','FAJAR','ANDRI FAJAR HAPIDIN','XI','R6',2,'hs408','ps408','','SR01',NULL,'islam',1,'A'),
(409,'XI-TKJ3','TKJ','222310249','11133','MUHAMAD','ASEP MUHAMAD RAMADHAN','XI','R6',2,'hs409','ps409','','SR01',NULL,'islam',1,'A'),
(410,'XI-TKJ3','TKJ','222310038','11134','MAULANA','AZIS MAULANA ','XI','R6',2,'hs410','ps410','','SR01',NULL,'islam',1,'A'),
(411,'XI-TKJ3','TKJ','222310051','11135','SETIAWAN','DAMA SETIAWAN','XI','R6',2,'hs411','ps411','','SR01',NULL,'islam',1,'A'),
(412,'XI-TKJ3','TKJ','222310056','11136','NAZRIL','DEDE NAZRIL CANDRA YUDA','XI','R6',2,'hs412','ps412','','SR01',NULL,'islam',1,'A'),
(413,'XI-TKJ3','TKJ','222310075','11137','DION','DION','XI','R6',2,'hs413','ps413','','SR01',NULL,'islam',1,'A'),
(414,'XI-TKJ3','TKJ','222310085','11138','SUBAKTI','FERDI SUBAKTI','XI','R6',2,'hs414','ps414','','SR01',NULL,'islam',1,'A'),
(415,'XI-TKJ3','TKJ','222310094','11139','KUSUMAWATI','HANI KUSUMAWATI','XI','R6',2,'hs415','ps415','','SR01',NULL,'islam',1,'A'),
(416,'XI-TKJ3','TKJ','222310095','11140','JUNIAR','HELMA JUNIAR','XI','R6',2,'hs416','ps416','','SR01',NULL,'islam',1,'A'),
(417,'XI-TKJ3','TKJ','222310098','11141','RAISA','IIS RAISA','XI','R6',2,'hs417','ps417','','SR01',NULL,'islam',1,'A'),
(418,'XI-TKJ3','TKJ','222310250','11142','IZATUNABIL','IKLIL IZATUNABIL','XI','R6',2,'hs418','ps418','','SR01',NULL,'islam',1,'A'),
(419,'XI-TKJ3','TKJ','222310106','11143','FARIED','INSAN FARIED PRATAMA','XI','R6',2,'hs419','ps419','','SR01',NULL,'islam',1,'A'),
(420,'XI-TKJ3','TKJ','222310109','11144','SRI','ISTI SRI DEWI NURAENI','XI','R6',2,'hs420','ps420','','SR01',NULL,'islam',1,'A'),
(421,'XI-TKJ3','TKJ','222310261','11145','ADRIAN','KHAERUL ADRIAN','XI','R7',2,'hs421','ps421','','SR01',NULL,'islam',1,'A'),
(422,'XI-TKJ3','TKJ','222310119','11146','NURFITRI','KINTAN NURFITRI KURNIA','XI','R7',2,'hs422','ps422','','SR01',NULL,'islam',1,'A'),
(423,'XI-TKJ3','TKJ','222310128','11147','NURHIDAYAT','LUKMAN NURHIDAYAT','XI','R7',2,'hs423','ps423','','SR01',NULL,'islam',1,'A'),
(424,'XI-TKJ3','TKJ','222310135','11148','ANDRIANI','MERY ANDRIANI ','XI','R7',2,'hs424','ps424','','SR01',NULL,'islam',1,'A'),
(425,'XI-TKJ3','TKJ','222310137','11149','ADJI','MUHAMAD ADJI NURMAJID','XI','R7',2,'hs425','ps425','','SR01',NULL,'islam',1,'A'),
(426,'XI-TKJ3','TKJ','222310139','11150','FAJAR','MUHAMAD FAJAR NUGRAHA','XI','R7',2,'hs426','ps426','','SR01',NULL,'islam',1,'A'),
(427,'XI-TKJ3','TKJ','222310260','11151','AKBAR','MUHAMMAD AKBAR SANDY','XI','R7',2,'hs427','ps427','','SR01',NULL,'islam',1,'A'),
(428,'XI-TKJ3','TKJ','222310156','11152','MUKTI','NANDIKA MUKTI AWALUDIN','XI','R7',2,'hs428','ps428','','SR01',NULL,'islam',1,'A'),
(429,'XI-TKJ3','TKJ','222310164','11153','FAUZI','PANJI FAUZI','XI','R7',2,'hs429','ps429','','SR01',NULL,'islam',1,'A'),
(430,'XI-TKJ3','TKJ','222310168','11154','MUHAMMAD','PIRQI MUHAMMAD AGNIYA','XI','R7',2,'hs430','ps430','','SR01',NULL,'islam',1,'A'),
(431,'XI-TKJ3','TKJ','222310175','11155','RIYANI','RAYA RIYANI PUTRI','XI','R7',2,'hs431','ps431','','SR01',NULL,'islam',1,'A'),
(432,'XI-TKJ3','TKJ','222310176','11156','JULIANTI','REPALINA JULIANTI','XI','R7',2,'hs432','ps432','','SR01',NULL,'islam',1,'A'),
(433,'XI-TKJ3','TKJ','222310188','11157','NADIRA','RIFA NADIRA SUPRIADI','XI','R7',2,'hs433','ps433','','SR01',NULL,'islam',1,'A'),
(434,'XI-TKJ3','TKJ','222310255','11158','BARA','SULTAN BARA YUDAYANA','XI','R7',2,'hs434','ps434','','SR01',NULL,'islam',1,'A'),
(435,'XI-TKJ3','TKJ','222310237','11159','AYU','YANTI AYU ARYANTI','XI','R7',2,'hs435','ps435','','SR01',NULL,'islam',1,'A'),
(436,'XI-TKJ3','TKJ','222310241','11160','SRIWAHYUNI','YUNI SRIWAHYUNI','XI','R7',2,'hs436','ps436','','SR01',NULL,'islam',1,'A'),
(437,'XI-ATPH','ATPH','222310020','11161','LYASARI','ALMA LYASARI','XI','R12',1,'hs437','ps437','','SR02',NULL,'islam',1,'A'),
(438,'XI-ATPH','ATPH','222310044','11162','HAFSAH','BONITA HAFSAH','XI','R12',1,'hs438','ps438','','SR02',NULL,'islam',1,'A'),
(439,'XI-ATPH','ATPH','222310159','11163','KAMALUDIN','FEBI KAMALUDIN','XI','R12',1,'hs439','ps439','','SR02',NULL,'islam',1,'A'),
(440,'XI-ATPH','ATPH','222310084','11164','WATI','KURNIA WATI','XI','R12',1,'hs440','ps440','','SR02',NULL,'islam',1,'A'),
(441,'XI-ATPH','ATPH','222310121','11165','NURAENI','NESA NURAENI','XI','R12',1,'hs441','ps441','','SR02',NULL,'islam',1,'A'),
(442,'XI-ATPH','ATPH','222310167','11166','NOVITA','PIA NOVITA','XI','R12',1,'hs442','ps442','','SR02',NULL,'islam',1,'A'),
(443,'XI-ATPH','ATPH','222310174','11167','WULANDARI','RANTI WULANDARI','XI','R12',1,'hs443','ps443','','SR02',NULL,'islam',1,'A'),
(444,'XI-ATPH','ATPH','222310177','11168','SRI','RESTI SRI AFRIANTI','XI','R12',1,'hs444','ps444','','SR02',NULL,'islam',1,'A'),
(445,'XI-ATPH','ATPH','222310185','11169','TAUFIQ','RIDWAN TAUFIQ','XI','R12',1,'hs445','ps445','','SR02',NULL,'islam',1,'A'),
(446,'XI-ATPH','ATPH','222310187','11170','AFRIANTI','RIFA AFRIANTI','XI','R12',1,'hs446','ps446','','SR02',NULL,'islam',1,'A'),
(447,'XI-ATPH','ATPH','222310193','11171','SITI','RINA SITI PATIMAH','XI','R12',1,'hs447','ps447','','SR02',NULL,'islam',1,'A'),
(448,'XI-ATPH','ATPH','222310198','11172','AULUDIN','RIZKI AULUDIN','XI','R12',1,'hs448','ps448','','SR02',NULL,'islam',1,'A'),
(449,'XI-ATPH','ATPH','222310199','11173','LEOGA','RIZKI LEOGA SEPPUTRA','XI','R12',1,'hs449','ps449','','SR02',NULL,'islam',1,'A'),
(450,'XI-ATPH','ATPH','222310232','11174','WIDAYANTI','WIDAYANTI','XI','R12',1,'hs450','ps450','','SR02',NULL,'islam',1,'A'),
(451,'XI-AKL1','AKL','222310010','11175','NISA','AI NISA HERPIANA','XI','R12',1,'hs451','ps451','','SR02',NULL,'islam',1,'A'),
(452,'XI-AKL1','AKL','222310052','11176','SHAHIDIL','DAVA SHAHIDIL ULLA','XI','R12',1,'hs452','ps452','','SR02',NULL,'islam',1,'A'),
(453,'XI-AKL1','AKL','222310061','11177','APRILIANI','DELLA APRILIANI','XI','R12',1,'hs453','ps453','','SR02',NULL,'islam',1,'A'),
(454,'XI-AKL1','AKL','222310063','11178','DWI','DENDA DWI PERMATA','XI','R12',1,'hs454','ps454','','SR02',NULL,'islam',1,'A'),
(455,'XI-AKL1','AKL','222310086','11179','MA’RIFATUL','FIRDA MA’RIFATUL HASANAH','XI','R12',1,'hs455','ps455','','SR02',NULL,'islam',1,'A'),
(456,'XI-AKL1','AKL','222310104','11180','ANDRIYANA','INDRA ANDRIYANA MULYANA','XI','R12',1,'hs456','ps456','','SR02',NULL,'islam',1,'A'),
(457,'XI-AKL1','AKL','222310126','11181','MILDANIA','LIRA MILDANIA','XI','R12',1,'hs457','ps457','','SR02',NULL,'islam',1,'A'),
(458,'XI-AKL1','AKL','222310158','11182','HARA','NAVISA HARA AWALIAH','XI','R12',1,'hs458','ps458','','SR02',NULL,'islam',1,'A'),
(459,'XI-AKL1','AKL','222310160','11183','AGUSTINA','NINDA AGUSTINA','XI','R12',1,'hs459','ps459','','SR02',NULL,'islam',1,'A'),
(460,'XI-AKL1','AKL','222310170','11184','PUTRI','PUTRI','XI','R12',1,'hs460','ps460','','SR02',NULL,'islam',1,'A'),
(461,'XI-AKL1','AKL','222310179','11185','ARIP','REVA ARIP VIANTI','XI','R12',1,'hs461','ps461','','SR02',NULL,'islam',1,'A'),
(462,'XI-AKL1','AKL','222310181','11186','AYUNI','REYINA AYUNI ANANDA','XI','R13',1,'hs462','ps462','','SR02',NULL,'islam',1,'A'),
(463,'XI-AKL1','AKL','222310184','11187','NURBANI','RIDA NURBANI','XI','R13',1,'hs463','ps463','','SR02',NULL,'islam',1,'A'),
(464,'XI-AKL1','AKL','222310205','11188','NURPADILAH','SALMAH NURPADILAH','XI','R13',1,'hs464','ps464','','SR02',NULL,'islam',1,'A'),
(465,'XI-AKL1','AKL','222310207','11189','NURHALIFAH','SALVA NURHALIFAH','XI','R13',1,'hs465','ps465','','SR02',NULL,'islam',1,'A'),
(466,'XI-AKL1','AKL','222310211','11190','SUPRIATIN','SANTI SUPRIATIN','XI','R13',1,'hs466','ps466','','SR02',NULL,'islam',1,'A'),
(467,'XI-AKL1','AKL','222310213','11191','AGUSTINA','SENA AGUSTINA','XI','R13',1,'hs467','ps467','','SR02',NULL,'islam',1,'A'),
(468,'XI-AKL1','AKL','222310228','11192','AZHAR','VIERA AZHAR AL RIYAH','XI','R13',1,'hs468','ps468','','SR02',NULL,'islam',1,'A'),
(469,'XI-AKL1','AKL','222310234','11193','WIDIYANTI','WIWIN WIDIYANTI','XI','R13',1,'hs469','ps469','','SR02',NULL,'islam',1,'A'),
(470,'XI-AKL1','AKL','222310235','11194','RAHMAWATI','WULAN RAHMAWATI','XI','R13',1,'hs470','ps470','','SR02',NULL,'islam',1,'A'),
(471,'XI-AKL1','AKL','222310236','11195','NURHALISA','YANI NURHALISA','XI','R13',1,'hs471','ps471','','SR02',NULL,'islam',1,'A'),
(472,'XI-AKL1','AKL','222310242','11196','FEBRIANTI','YUSI FEBRIANTI','XI','R13',1,'hs472','ps472','','SR02',NULL,'islam',1,'A'),
(473,'XI-AKL1','AKL','222310248','11197','ZAENI','ZIDAN ZAENI','XI','R13',1,'hs473','ps473','','SR02',NULL,'islam',1,'A'),
(474,'XI-AKL2','AKL','222310021','11198','AMELIA','AMEL AMELIA','XI','R13',1,'hs474','ps474','','SR02',NULL,'islam',1,'A'),
(475,'XI-AKL2','AKL','222310024','11199','PERMATASARI','AMELIA PERMATASARI','XI','R13',1,'hs475','ps475','','SR02',NULL,'islam',1,'A'),
(476,'XI-AKL2','AKL','222310030','11200','PUTRI','ANISA PUTRI','XI','R13',1,'hs476','ps476','','SR02',NULL,'islam',1,'A'),
(477,'XI-AKL2','AKL','222310055','11201','NOPIA','DEA NOPIA SOPIANI','XI','R13',1,'hs477','ps477','','SR02',NULL,'islam',1,'A'),
(478,'XI-AKL2','AKL','222310060','11202','ANANDA','DELIS ANANDA PUTRI','XI','R13',1,'hs478','ps478','','SR02',NULL,'islam',1,'A'),
(479,'XI-AKL2','AKL','222310067','11203','ROM','DESTRI ROM RAHMAWATI','XI','R13',1,'hs479','ps479','','SR02',NULL,'islam',1,'A'),
(480,'XI-AKL2','AKL','222310077','11204','NUR','ENENG NUR HOLIFAH','XI','R13',1,'hs480','ps480','','SR02',NULL,'islam',1,'A'),
(481,'XI-AKL2','AKL','222310088','11205','INDRIYANI','FITRI INDRIYANI','XI','R13',1,'hs481','ps481','','SR02',NULL,'islam',1,'A'),
(482,'XI-AKL2','AKL','222310103','11206','MELIAPUTRI','INDI MELIAPUTRI','XI','R13',1,'hs482','ps482','','SR02',NULL,'islam',1,'A'),
(483,'XI-AKL2','AKL','222310105','11207','SRIDA','INDRI SRIDA ASTUTI','XI','R13',1,'hs483','ps483','','SR02',NULL,'islam',1,'A'),
(484,'XI-AKL2','AKL','222310112','11208','NURUL','JENI NURUL AZMI','XI','R13',1,'hs484','ps484','','SR02',NULL,'islam',1,'A'),
(485,'XI-AKL2','AKL','222310113','11209','PUTRI','JUWIE PUTRI AULIA','XI','R13',1,'hs485','ps485','','SR02',NULL,'islam',1,'A'),
(486,'XI-AKL2','AKL','222310127','11210','MAULIYA','LOLA MAULIYA','XI','R13',1,'hs486','ps486','','SR02',NULL,'islam',1,'A'),
(487,'XI-AKL2','AKL','222310131','11211','MEILANI','MANDA MEILANI','XI','R13',1,'hs487','ps487','','SR02',NULL,'islam',1,'A'),
(488,'XI-AKL2','AKL','222310133','11212','KHOERUN','MELDA KHOERUN NAFISAH','XI','R14',1,'hs488','ps488','','SR02',NULL,'islam',1,'A'),
(489,'XI-AKL2','AKL','222310161','11213','HOERUNISA','NISA HOERUNISA','XI','R14',1,'hs489','ps489','','SR02',NULL,'islam',1,'A'),
(490,'XI-AKL2','AKL','222310178','11214','MEILANI','RESYA MEILANI ','XI','R14',1,'hs490','ps490','','SR02',NULL,'islam',1,'A'),
(491,'XI-AKL2','AKL','222310191','11215','KRISNIAWAN','RIMA KRISNIAWAN','XI','R14',1,'hs491','ps491','','SR02',NULL,'islam',1,'A'),
(492,'XI-AKL2','AKL','222310192','11216','RINA','RINA','XI','R14',1,'hs492','ps492','','SR02',NULL,'islam',1,'A'),
(493,'XI-AKL2','AKL','222310209','11217','KRISDIANTI','SANIA KRISDIANTI','XI','R14',1,'hs493','ps493','','SR02',NULL,'islam',1,'A'),
(494,'XI-AKL2','AKL','222310212','11218','NOVIA','SASTA NOVIA','XI','R14',1,'hs494','ps494','','SR02',NULL,'islam',1,'A'),
(495,'XI-AKL2','AKL','222310216','11219','OKTAVIA','SINDI OKTAVIA','XI','R14',1,'hs495','ps495','','SR02',NULL,'islam',1,'A'),
(496,'XI-AKL2','AKL','222310217','11220','AAT','SITI AAT KOMARIAH','XI','R14',1,'hs496','ps496','','SR02',NULL,'islam',1,'A'),
(497,'XI-AKL2','AKL','222310219','11221','RAHIL','SITI RAHIL AZZAHRA','XI','R14',1,'hs497','ps497','','SR02',NULL,'islam',1,'A'),
(498,'XI-AKL2','AKL','222310223','11222','SINTIA','TIA SINTIA','XI','R14',1,'hs498','ps498','','SR02',NULL,'islam',1,'A'),
(499,'XI-AKL2','AKL','222310240','11223','','YULIANTI','XI','R14',1,'hs499','ps499','','SR02',NULL,'islam',1,'A'),
(500,'XI-AKL2','AKL','222310244','11224','INDRIA','ZAHRA INDRIA AGUSTINE','XI','R14',1,'hs500','ps500','','SR02',NULL,'islam',1,'A'),
(501,'XI-DKV','DKV','222310002','11225','RAHMANA','ADI RAHMANA','XI','R14',1,'hs501','ps501','','SR02',NULL,'islam',1,'A'),
(502,'XI-DKV','DKV','222310016','11226','GIAN','ALFHIN GIAN PERDANA','XI','R14',1,'hs502','ps502','','SR02',NULL,'islam',1,'A'),
(503,'XI-DKV','DKV','222310039','11227','VAUZAN','AZRIEL VAUZAN','XI','R14',1,'hs503','ps503','','SR02',NULL,'islam',1,'A'),
(504,'XI-DKV','DKV','222310069','11228','PUTTI','DEVITA PUTTI AZZAHRA','XI','R14',1,'hs504','ps504','','SR02',NULL,'islam',1,'A'),
(505,'XI-DKV','DKV','222310072','11229','MARDIANA','DIKA MARDIANA NUR HIDAYAH','XI','R14',1,'hs505','ps505','','SR02',NULL,'islam',1,'A'),
(506,'XI-DKV','DKV','222310092','11230','ATSANIYASHAFA','GHEISCA ATSANIYASHAFA','XI','R14',1,'hs506','ps506','','SR02',NULL,'islam',1,'A'),
(507,'XI-DKV','DKV','222310100','11231','HASANAH','IMROATUL HASANAH','XI','R14',1,'hs507','ps507','','SR02',NULL,'islam',1,'A'),
(508,'XI-DKV','DKV','222310114','11232','PUTRIYANIKA','JUWITA PUTRIYANIKA','XI','R14',1,'hs508','ps508','','SR02',NULL,'islam',1,'A'),
(509,'XI-DKV','DKV','222310117','11233','LAELA','KANIA LAELA SARI','XI','R14',1,'hs509','ps509','','SR02',NULL,'islam',1,'A'),
(510,'XI-DKV','DKV','222310204','11234','SUGIANTO','ROBI SUGIANTO','XI','R14',1,'hs510','ps510','','SR02',NULL,'islam',1,'A'),
(511,'XI-DKV','DKV','222310251','11235','ZULHIJAH','ROBI ZULHIJAH','XI','R14',1,'hs511','ps511','','SR02',NULL,'islam',1,'A'),
(512,'XI-DKV','DKV','222310215','11236','OKTAVIA','SILVIA OKTAVIA HERNAWAN','XI','R14',1,'hs512','ps512','','SR02',NULL,'islam',1,'A'),
(513,'XI-DKV','DKV','222310222','11237','AMELIA','TIA AMELIA','XI','R14',1,'hs513','ps513','','SR02',NULL,'islam',1,'A'),
(514,'XII-TKRO1','TKRO','212210001','12001','SIFA','ABDULAH SIFA','XII','R7',2,'hs514','ps514','','SR02',NULL,'islam',1,'A'),
(515,'XII-TKRO1','TKRO','212210014','12002','ALFIANSYAH','ALFI ALFIANSYAH','XII','R7',2,'hs515','ps515','','SR02',NULL,'islam',1,'A'),
(516,'XII-TKRO1','TKRO','212210016','12003','ALYA','ALYA','XII','R7',2,'hs516','ps516','','SR02',NULL,'islam',1,'A'),
(517,'XII-TKRO1','TKRO','212210020','12004','FIRMANSYAH','ANGGA FIRMANSYAH','XII','R7',2,'hs517','ps517','','SR02',NULL,'islam',1,'A'),
(518,'XII-TKRO1','TKRO','212210021','12005','RIANA','ANGGI RIANA','XII','R7',2,'hs518','ps518','','SR02',NULL,'islam',1,'A'),
(519,'XII-TKRO1','TKRO','212210025','12006','KHEMAL','ARIES KHEMAL HERMAWAN','XII','R7',2,'hs519','ps519','','SR02',NULL,'islam',1,'A'),
(520,'XII-TKRO1','TKRO','212210038','12007','SETIAWAN','DANDI SETIAWAN','XII','R7',2,'hs520','ps520','','SR02',NULL,'islam',1,'A'),
(521,'XII-TKRO1','TKRO','212210042','12008','HAPIAR','DENA HAPIAR','XII','R7',2,'hs521','ps521','','SR02',NULL,'islam',1,'A'),
(522,'XII-TKRO1','TKRO','212210048','12009','YANUAR','DIKI YANUAR RISWANDI','XII','R8',2,'hs522','ps522','','SR02',NULL,'islam',1,'A'),
(523,'XII-TKRO1','TKRO','212210052','12010','SAPUTRA','DIPA SAPUTRA','XII','R8',2,'hs523','ps523','','SR02',NULL,'islam',1,'A'),
(524,'XII-TKRO1','TKRO','212210055','12011','SUPRIYADI','EKA SUPRIYADI','XII','R8',2,'hs524','ps524','','SR02',NULL,'islam',1,'A'),
(525,'XII-TKRO1','TKRO','212210059','12012','FATURRAHMAN','FAJAR FATURRAHMAN','XII','R8',2,'hs525','ps525','','SR02',NULL,'islam',1,'A'),
(526,'XII-TKRO1','TKRO','222311204','12013','MAULANA','FAJAR MAULANA','XII','R8',2,'hs526','ps526','','SR02',NULL,'islam',1,'A'),
(527,'XII-TKRO1','TKRO','212210062','12014','ROHMAN','FARIZ ROHMAN','XII','R8',2,'hs527','ps527','','SR02',NULL,'islam',1,'A'),
(528,'XII-TKRO1','TKRO','202110082','12015','ROSADI','IMRAN ROSADI','XII','R8',2,'hs528','ps528','','SR02',NULL,'islam',1,'A'),
(529,'XII-TKRO1','TKRO','212210108','12016','DIPA','MUHAMMAD DIPA RAMADHAN','XII','R8',2,'hs529','ps529','','SR02',NULL,'islam',1,'A'),
(530,'XII-TKRO1','TKRO','212210114','12017','BAGUS','NANDA BAGUS PRANANDA','XII','R8',2,'hs530','ps530','','SR02',NULL,'islam',1,'A'),
(531,'XII-TKRO1','TKRO','212210117','12018','NUANSA','NASA NUANSA','XII','R8',2,'hs531','ps531','','SR02',NULL,'islam',1,'A'),
(532,'XII-TKRO1','TKRO','212210125','12019','DWI','PEBRIAN DWI PRAMANA PUTRA','XII','R8',2,'hs532','ps532','','SR02',NULL,'islam',1,'A'),
(533,'XII-TKRO1','TKRO','212210128','12020','RAMDANI','RAMDANI','XII','R8',2,'hs533','ps533','','SR02',NULL,'islam',1,'A'),
(534,'XII-TKRO1','TKRO','212210134','12021','TIJANI','REDIF TIJANI','XII','R8',2,'hs534','ps534','','SR02',NULL,'islam',1,'A'),
(535,'XII-TKRO1','TKRO','212210138','12022','RAMDANI','RENDY RAMDANI','XII','R8',2,'hs535','ps535','','SR02',NULL,'islam',1,'A'),
(536,'XII-TKRO1','TKRO','212210140','12023','RHAMDAN','RHAMDAN','XII','R8',2,'hs536','ps536','','SR02',NULL,'islam',1,'A'),
(537,'XII-TKRO1','TKRO','212210142','12024','EFENDI','RIDWAN EFENDI','XII','R8',2,'hs537','ps537','','SR02',NULL,'islam',1,'A'),
(538,'XII-TKRO1','TKRO','212210148','12025','NUR','RIKA NUR NAENI','XII','R8',2,'hs538','ps538','','SR02',NULL,'islam',1,'A'),
(539,'XII-TKRO1','TKRO','212210152','12026','TRISNAWATI','RISMA TRISNAWATI','XII','R8',2,'hs539','ps539','','SR02',NULL,'islam',1,'A'),
(540,'XII-TKRO1','TKRO','212210155','12027','NUGRAHA','RIZKI NUGRAHA','XII','R8',2,'hs540','ps540','','SR02',NULL,'islam',1,'A'),
(541,'XII-TKRO1','TKRO','212210172','12028','NURUL','SOPWAN NURUL IBAD','XII','R8',2,'hs541','ps541','','SR02',NULL,'islam',1,'A'),
(542,'XII-TKRO1','TKRO','212210180','12029','PERDANA','TIO PERDANA','XII','R8',2,'hs542','ps542','','SR02',NULL,'islam',1,'A'),
(543,'XII-TKRO2','TKRO','212210005','12030','SODIKIN','ADIN SODIKIN','XII','R8',2,'hs543','ps543','','SR02',NULL,'islam',1,'A'),
(544,'XII-TKRO2','TKRO','212210006','12031','AFEF','AFEF','XII','R8',2,'hs544','hs544','','SR02',NULL,'islam',1,'A'),
(545,'XII-TKRO2','TKRO','212210007','12032','HERMAWAN','AGUNG HERMAWAN','XII','R8',2,'hs545','ps545','','SR02',NULL,'islam',1,'A'),
(546,'XII-TKRO2','TKRO','212210012','12033','NURFAUZI','AJI NURFAUZI','XII','R9',2,'hs546','ps546','','SR02',NULL,'islam',1,'A'),
(547,'XII-TKRO2','TKRO','212210018','12034','PRATAMA','ANANDA PRATAMA ADITYA','XII','R9',2,'hs547','ps547','','SR02',NULL,'islam',1,'A'),
(548,'XII-TKRO2','TKRO','212210023','12035','SURYADI','ARI SURYADI','XII','R9',2,'hs548','ps548','','SR02',NULL,'islam',1,'A'),
(549,'XII-TKRO2','TKRO','212210024','12036','MUHAMMAD','ARIEL MUHAMMAD FAHRIZAL','XII','R9',2,'hs549','ps549','','SR02',NULL,'islam',1,'A'),
(550,'XII-TKRO2','TKRO','212210031','12037','PERMANA','BAYU PERMANA','XII','R9',2,'hs550','ps550','','SR02',NULL,'islam',1,'A'),
(551,'XII-TKRO2','TKRO','212210041','12038','ABDUL','DEDE ABDUL SOPIAN','XII','R9',2,'hs551','ps551','','SR02',NULL,'islam',1,'A'),
(552,'XII-TKRO2','TKRO','212210044','12039','DENI','DENI','XII','R9',2,'hs552','ps552','','SR02',NULL,'islam',1,'A'),
(553,'XII-TKRO2','TKRO','212210047','12040','RAMDANI','DIDA RAMDANI','XII','R9',2,'hs553','ps553','','SR02',NULL,'islam',1,'A'),
(554,'XII-TKRO2','TKRO','212210051','12041','SUMIRAT','DINDIN SUMIRAT ABDUL AZIS','XII','R9',2,'hs554','ps554','','SR02',NULL,'islam',1,'A'),
(555,'XII-TKRO2','TKRO','212210057','12042','MUBAROK','FAHMI MUBAROK','XII','R9',2,'hs555','ps555','','SR02',NULL,'islam',1,'A'),
(556,'XII-TKRO2','TKRO','212210069','12043','NUR','GALUH NUR AGUSTIN','XII','R9',2,'hs556','ps556','','SR02',NULL,'islam',1,'A'),
(557,'XII-TKRO2','TKRO','212210071','12044','SHAMINAR','GALYH SHAMINAR','XII','R9',2,'hs557','ps557','','SR02',NULL,'islam',1,'A'),
(558,'XII-TKRO2','TKRO','212210076','12045','NURHOLIK','HILMAN NURHOLIK','XII','R9',2,'hs558','ps558','','SR02',NULL,'islam',1,'A'),
(559,'XII-TKRO2','TKRO','212210086','12046','JAMJAM','JAMJAM','XII','R9',2,'hs559','ps559','','SR02',NULL,'islam',1,'A'),
(560,'XII-TKRO2','TKRO','212210093','12047','PERMANA','LUKMAN PERMANA','XII','R9',2,'hs560','ps560','','SR02',NULL,'islam',1,'A'),
(561,'XII-TKRO2','TKRO','222311202','12048','GANI','MUHAMAD GANI NURPALAH','XII','R9',2,'hs561','ps561','','SR02',NULL,'islam',1,'A'),
(562,'XII-TKRO2','TKRO','212210106','12049','IHSAN','MUHAMAD IHSAN','XII','R9',2,'hs562','ps562','','SR02',NULL,'islam',1,'A'),
(563,'XII-TKRO2','TKRO','212210115','12050','GUSTIANA','NANDA GUSTIANA','XII','R9',2,'hs563','ps563','','SR02',NULL,'islam',1,'A'),
(564,'XII-TKRO2','TKRO','212210116','12051','NAZARUDIN','NANDI NAZARUDIN AHSAN','XII','R9',2,'hs564','ps564','','SR02',NULL,'islam',1,'A'),
(565,'XII-TKRO2','TKRO','212210124','12052','RIJKI','PAUJAN RIJKI RAMADAN','XII','R9',2,'hs565','ps565','','SR02',NULL,'islam',1,'A'),
(566,'XII-TKRO2','TKRO','222311201','12053','SUTAN','RAKA SUTAN RAIHAN','XII','R9',2,'hs566','ps566','','SR02',NULL,'islam',1,'A'),
(567,'XII-TKRO2','TKRO','212210133','12054','FEBRIAN','REDIANA FEBRIAN','XII','R9',2,'hs567','ps567','','SR02',NULL,'islam',1,'A'),
(568,'XII-TKRO2','TKRO','212210136','12055','NAPUTRA','REGA NAPUTRA YAHYA','XII','R9',2,'hs568','ps568','','SR02',NULL,'islam',1,'A'),
(569,'XII-TKRO2','TKRO','212210145','12056','MUHAMMAD','RIFKY MUHAMMAD AKHBAR','XII','R9',2,'hs569','ps569','','SR02',NULL,'islam',1,'A'),
(570,'XII-TKRO2','TKRO','212210154','12057','ZAELANI','RIVAL ZAELANI','XII','R10',2,'hs570','ps570','','SR02',NULL,'islam',1,'A'),
(571,'XII-TKRO2','TKRO','212210158','12058','SAEPUL','ROBI SAEPUL ROBBANI','XII','R10',2,'hs571','ps571','','SR02',NULL,'islam',1,'A'),
(572,'XII-TKRO2','TKRO','212210188','12059','YUSEP','YUSEP','XII','R10',2,'hs572','ps572','','SR02',NULL,'islam',1,'A'),
(573,'XII-TKJ1','TKJ','212210028','12060','SEPTIARA','AYI SEPTIARA','XII','R10',2,'hs573','ps573','','SR02',NULL,'islam',1,'A'),
(574,'XII-TKJ1','TKJ','212210034','12061','CEPRIYANA','CEPRIYANA','XII','R10',2,'hs574','ps574','','SR02',NULL,'islam',1,'A'),
(575,'XII-TKJ1','TKJ','212210061','12062','TSALUT','FAJRI TSALUT MOCHAMMAD HABIB','XII','R10',2,'hs575','ps575','','SR02',NULL,'islam',1,'A'),
(576,'XII-TKJ1','TKJ','212210063','12063','NITI','FAUZIAH NITI MAULANI','XII','R10',2,'hs576','ps576','','SR02',NULL,'islam',1,'A'),
(577,'XII-TKJ1','TKJ','212210073','12064','NUR','HANI NUR FAUZIAH','XII','R10',2,'hs577','ps577','','SR02',NULL,'islam',1,'A'),
(578,'XII-TKJ1','TKJ','212210078','12065','SIHABUDIN','IHAB SIHABUDIN','XII','R10',2,'hs578','ps578','','SR02',NULL,'islam',1,'A'),
(579,'XII-TKJ1','TKJ','212210087','12066','ROSADI','IMRON ROSADI','XII','R10',2,'hs579','ps579','','SR02',NULL,'islam',1,'A'),
(580,'XII-TKJ1','TKJ','212210083','12067','INTAN','INTAN','XII','R10',2,'hs580','ps580','','SR02',NULL,'islam',1,'A'),
(581,'XII-TKJ1','TKJ','212210088','12068','HABIBAH','LAILA HABIBAH NURFALAH','XII','R10',2,'hs581','ps581','','SR02',NULL,'islam',1,'A'),
(582,'XII-TKJ1','TKJ','212210090','12069','NURAENI','LINDA NURAENI','XII','R10',2,'hs582','ps582','','SR02',NULL,'islam',1,'A'),
(583,'XII-TKJ1','TKJ','212210091','12070','HASNA','LINGGA HASNA MARDHIA','XII','R10',2,'hs583','ps583','','SR02',NULL,'islam',1,'A'),
(584,'XII-TKJ1','TKJ','212210092','12071','ARFINA','LISNA ARFINA','XII','R10',2,'hs584','ps584','','SR02',NULL,'islam',1,'A'),
(585,'XII-TKJ1','TKJ','212210095','12072','ANWAR','M. ANWAR AL ANSORI','XII','R10',2,'hs585','ps585','','SR02',NULL,'islam',1,'A'),
(586,'XII-TKJ1','TKJ','212210110','12073','RIKI','MUHAMMAD RIKI FAHRIZAL','XII','R10',2,'hs586','ps586','','SR02',NULL,'islam',1,'A'),
(587,'XII-TKJ1','TKJ','212210112','12074','YUNINDA','NADIYA YUNINDA PUTRI','XII','R10',2,'hs587','ps587','','SR02',NULL,'islam',1,'A'),
(588,'XII-TKJ1','TKJ','212210118','12075','RIZALDI','NAZRIEL RIZALDI','XII','R10',2,'hs588','ps588','','SR02',NULL,'islam',1,'A'),
(589,'XII-TKJ1','TKJ','212210119','12076','RAHMA','NIKEN RAHMA AYU','XII','R10',2,'hs589','ps589','','SR02',NULL,'islam',1,'A'),
(590,'XII-TKJ1','TKJ','212210123','12077','MAULANA','PANJI MAULANA','XII','R10',2,'hs590','ps590','','SR02',NULL,'islam',1,'A'),
(591,'XII-TKJ1','TKJ','212210131','12078','MULYANI','RANI MULYANI','XII','R10',2,'hs591','ps591','','SR02',NULL,'islam',1,'A'),
(592,'XII-TKJ1','TKJ','212210139','12079','PURWANTI','RESTI PURWANTI','XII','R10',2,'hs592','ps592','','SR02',NULL,'islam',1,'A'),
(593,'XII-TKJ1','TKJ','212210144','12080','REZA','RIFKI REZA MAULANA','XII','R10',2,'hs593','ps593','','SR02',NULL,'islam',1,'A'),
(594,'XII-TKJ1','TKJ','212210150','12081','PEBRIANTI','RINI PEBRIANTI','XII','R11',2,'hs594','ps594','','SR02',NULL,'islam',1,'A'),
(595,'XII-TKJ1','TKJ','212210153','12082','RISMAYA','RISMAYA','XII','R11',2,'hs595','ps595','','SR02',NULL,'islam',1,'A'),
(596,'XII-TKJ1','TKJ','212210162','12083','SETIA','SALSABILA SETIA AGUSTINA','XII','R11',2,'hs596','ps596','','SR02',NULL,'islam',1,'A'),
(597,'XII-TKJ1','TKJ','212210167','12084','SINTA','SINTA','XII','R11',2,'hs597','ps597','','SR02',NULL,'islam',1,'A'),
(598,'XII-TKJ1','TKJ','212210168','12085','NURBAYA','SINTA NURBAYA','XII','R11',2,'hs598','ps598','','SR02',NULL,'islam',1,'A'),
(599,'XII-TKJ1','TKJ','212210189','12086','PUTRA','ZIDAN PUTRA HAQIQI','XII','R11',2,'hs599','ps599','','SR02',NULL,'islam',1,'A'),
(600,'XII-TKJ2','TKJ','212210190','12087','RIDWAN','ADE RIDWAN NULHOLIL BARIZ','XII','R11',2,'hs600','ps600','','SR02',NULL,'islam',1,'A'),
(601,'XII-TKJ2','TKJ','212210010','12088','AHMAD','AJI AHMAD PAUJI','XII','R11',2,'hs601','ps601','','SR02',NULL,'islam',1,'A'),
(602,'XII-TKJ2','TKJ','212210013','12089','AMELIA','ALDA AMELIA','XII','R11',2,'hs602','ps602','','SR02',NULL,'islam',1,'A'),
(603,'XII-TKJ2','TKJ','212210017','12090','SEPTIANI','AMELIA SEPTIANI','XII','R11',2,'hs603','ps603','','SR02',NULL,'islam',1,'A'),
(604,'XII-TKJ2','TKJ','212210026','12091','YULIANI','ASTI YULIANI','XII','R11',2,'hs604','ps604','','SR02',NULL,'islam',1,'A'),
(605,'XII-TKJ2','TKJ','212210045','12092','DEWI','DERATNA DEWI','XII','R11',2,'hs605','ps605','','SR02',NULL,'islam',1,'A'),
(606,'XII-TKJ2','TKJ','212210046','12093','MAULANA','DIDA MAULANA','XII','R11',2,'hs606','ps606','','SR02',NULL,'islam',1,'A'),
(607,'XII-TKJ2','TKJ','212210050','12094','ARMALIN','DINDA ARMALIN','XII','R11',2,'hs607','ps607','','SR02',NULL,'islam',1,'A'),
(608,'XII-TKJ2','TKJ','212210053','12095','NUR','DIVA NUR AULIYA AZZAHRA WANNI','XII','R11',2,'hs608','ps608','','SR02',NULL,'islam',1,'A'),
(609,'XII-TKJ2','TKJ','212210060','12096','IQBAL','FAJAR IQBAL MAULANA','XII','R11',2,'hs609','ps609','','SR02',NULL,'islam',1,'A'),
(610,'XII-TKJ2','TKJ','212210068','12097','IBRAHIM','GALIH IBRAHIM','XII','R11',2,'hs610','ps610','','SR02',NULL,'islam',1,'A'),
(611,'XII-TKJ2','TKJ','212210074','12098','SULTIANI','HANI SULTIANI','XII','R11',2,'hs611','ps611','','SR02',NULL,'islam',1,'A'),
(612,'XII-TKJ2','TKJ','212210077','12099','ABDULAH','HUSEN ABDULAH','XII','R11',2,'hs612','ps612','','SR02',NULL,'islam',1,'A'),
(613,'XII-TKJ2','TKJ','212210084','12100','MAULANA','IRPAN MAULANA','XII','R11',2,'hs613','ps613','','SR02',NULL,'islam',1,'A'),
(614,'XII-TKJ2','TKJ','212210191','12101','TIAR','KHARISMA TIAR','XII','R11',2,'hs614','ps614','','SR02',NULL,'islam',1,'A'),
(615,'XII-TKJ2','TKJ','212210098','12102','KANIA','MAYA KANIA DEWI','XII','R11',2,'hs615','ps615','','SR02',NULL,'islam',1,'A'),
(616,'XII-TKJ2','TKJ','212210099','12103','AGUSTIN','MEGA AGUSTIN','XII','R11',2,'hs616','ps616','','SR02',NULL,'islam',1,'A'),
(617,'XII-TKJ2','TKJ','212210101','12104','AMALIA','MIA AMALIA TRIANI','XII','R11',2,'hs617','ps617','','SR02',NULL,'islam',1,'A'),
(618,'XII-TKJ2','TKJ','212210132','12105','ADRIAN','RAPLI ADRIAN NURJATI','XII','R12',2,'hs618','ps618','','SR02',NULL,'islam',1,'A'),
(619,'XII-TKJ2','TKJ','212210160','12106','ROHMAT','ROHMAT','XII','R12',2,'hs619','ps619','','SR02',NULL,'islam',1,'A'),
(620,'XII-TKJ2','TKJ','212210161','12107','RUSDIANA','RUSDIANA','XII','R12',2,'hs620','ps620','','SR02',NULL,'islam',1,'A'),
(621,'XII-TKJ2','TKJ','212210163','12108','SAWALUDIN','SENDI SAWALUDIN','XII','R12',2,'hs621','ps621','','SR02',NULL,'islam',1,'A'),
(622,'XII-TKJ2','TKJ','212210170','12109','SADIYAH','SITI SADIYAH','XII','R12',2,'hs622','ps622','','SR02',NULL,'islam',1,'A'),
(623,'XII-TKJ2','TKJ','212210196','12110','UNTARI','SITI UNTARI','XII','R12',2,'hs623','ps623','','SR02',NULL,'islam',1,'A'),
(624,'XII-TKJ2','TKJ','212210178','12111','NURAENI','TIA NURAENI','XII','R12',2,'hs624','ps624','','SR02',NULL,'islam',1,'A'),
(625,'XII-TKJ2','TKJ','212210181','12112','FITRIA','TISYA FITRIA','XII','R12',2,'hs625','ps625','','SR02',NULL,'islam',1,'A'),
(626,'XII-TKJ2','TKJ','212210185','12113','DZULKIFLI','WILID DZULKIFLI','XII','R12',2,'hs626','ps626','','SR02',NULL,'islam',1,'A'),
(627,'XII-TKJ2','TKJ','212210186','12114','KURNIASIH','YANYAN KURNIASIH','XII','R12',2,'hs627','ps627','','SR02',NULL,'islam',1,'A'),
(628,'XII-TKJ3','TKJ','212210002','12115','ISTI','ADE ISTI ISMAYANTI','XII','R12',2,'hs628','ps628','','SR02',NULL,'islam',1,'A'),
(629,'XII-TKJ3','TKJ','212210003','12116','REGI','ADE REGI HERDIANA','XII','R12',2,'hs629','ps629','','SR02',NULL,'islam',1,'A'),
(630,'XII-TKJ3','TKJ','212210004','12117','SAMSA','ADE SAMSA ABDULAH','XII','R12',2,'hs630','ps630','','SR02',NULL,'islam',1,'A'),
(631,'XII-TKJ3','TKJ','212210037','12118','DANDI','DANDI','XII','R12',2,'hs631','ps631','','SR02',NULL,'islam',1,'A'),
(632,'XII-TKJ3','TKJ','212210039','12119','RAMDANI','DANI RAMDANI','XII','R12',2,'hs632','ps632','','SR02',NULL,'islam',1,'A'),
(633,'XII-TKJ3','TKJ','212210043','12120','SUNDARA','DENDA SUNDARA','XII','R12',2,'hs633','ps633','','SR02',NULL,'islam',1,'A'),
(634,'XII-TKJ3','TKJ','212210054','12121','MUHAMAD','DIZA MUHAMAD SURYA','XII','R12',2,'hs634','ps634','','SR02',NULL,'islam',1,'A'),
(635,'XII-TKJ3','TKJ','212210056','12122','NAFISAH','ENI NAFISAH','XII','R12',2,'hs635','ps635','','SR02',NULL,'islam',1,'A'),
(636,'XII-TKJ3','TKJ','212210058','12123','ARGA','FAHREZI ARGA DWI RIZKY','XII','R12',2,'hs636','ps636','','SR02',NULL,'islam',1,'A'),
(637,'XII-TKJ3','TKJ','212210066','12124','MULYATI','FINA MULYATI','XII','R12',2,'hs637','ps637','','SR02',NULL,'islam',1,'A'),
(638,'XII-TKJ3','TKJ','212210067','12125','SAH','FIRMAN SAH','XII','R12',2,'hs638','ps638','','SR02',NULL,'islam',1,'A'),
(639,'XII-TKJ3','TKJ','212210089','12126','RAMDANI','LENI RAMDANI','XII','R12',2,'hs639','ps639','','SR02',NULL,'islam',1,'A'),
(640,'XII-TKJ3','TKJ','212210094','12127','LUSTIANI','LUSTI LUSTIANI','XII','R12',2,'hs640','ps640','','SR02',NULL,'islam',1,'A'),
(641,'XII-TKJ3','TKJ','212210096','12128','NUGRAHA','MAHARDIKA NUGRAHA','XII','R12',2,'hs641','ps641','','SR02',NULL,'islam',1,'A'),
(642,'XII-TKJ3','TKJ','212210104','12129','PERMATA','MIRA PERMATA SARI','XII','R13',2,'hs642','ps642','','SR02',NULL,'islam',1,'A'),
(643,'XII-TKJ3','TKJ','212210109','12130','MUGNIE','MUHAMAD MUGNIE','XII','R13',2,'hs643','ps643','','SR02',NULL,'islam',1,'A'),
(644,'XII-TKJ3','TKJ','212210111','12131','CAHYATI','NADILLA CAHYATI','XII','R13',2,'hs644','ps644','','SR02',NULL,'islam',1,'A'),
(645,'XII-TKJ3','TKJ','212210121','12132','NURJANAH','NURJANAH','XII','R13',2,'hs645','ps645','','SR02',NULL,'islam',1,'A'),
(646,'XII-TKJ3','TKJ','212210122','12133','RAHMAWATI','PANIA RAHMAWATI','XII','R13',2,'hs646','ps646','','SR02',NULL,'islam',1,'A'),
(647,'XII-TKJ3','TKJ','212210135','12134','NURKHOFI','REFALDI NURKHOFI','XII','R13',2,'hs647','ps647','','SR02',NULL,'islam',1,'A'),
(648,'XII-TKJ3','TKJ','212210141','12135','JULIANTI','RIA JULIANTI','XII','R13',2,'hs648','ps648','','SR02',NULL,'islam',1,'A'),
(649,'XII-TKJ3','TKJ','212210143','12136','ARDIAN','RIFKI ARDIAN RUDIANSYAH','XII','R13',2,'hs649','ps649','','SR02',NULL,'islam',1,'A'),
(650,'XII-TKJ3','TKJ','212210171','12137','MARHAMAH','SOFIYYATUL MARHAMAH','XII','R13',2,'hs650','ps650','','SR02',NULL,'islam',1,'A'),
(651,'XII-TKJ3','TKJ','212210174','12138','SULISTIANI','SULISTIANI','XII','R13',2,'hs651','ps651','','SR02',NULL,'islam',1,'A'),
(652,'XII-TKJ3','TKJ','212210179','12139','PUTRI','TIA PUTRI RAMADHANI','XII','R13',2,'hs652','ps652','','SR02',NULL,'islam',1,'A'),
(653,'XII-TKJ3','TKJ','212210183','12140','AZZAHRA','WAFFA AZZAHRA','XII','R13',2,'hs653','ps653','','SR02',NULL,'islam',1,'A'),
(654,'XII-TKJ3','TKJ','212210184','12141','MESA','WIDIA MESA','XII','R13',2,'hs654','ps654','','SR02',NULL,'islam',1,'A'),
(655,'XII-TKJ3','TKJ','212210187','12142','GIANNIKA','YUKE GIANNIKA ALFIANNY','XII','R13',2,'hs655','ps655','','SR02',NULL,'islam',1,'A'),
(656,'XII-ATPH','ATPH','212210049','12143','SAPUTRA','DIMAS SAPUTRA','XII','R13',2,'hs656','ps656','','SR02',NULL,'islam',1,'A'),
(657,'XII-ATPH','ATPH','212210199','12144','ARDIANSYAH','FERDI ARDIANSYAH','XII','R13',2,'hs657','ps657','','SR02',NULL,'islam',1,'A'),
(658,'XII-ATPH','ATPH','212210146','12145','NURUL','RIFQI NURUL SHIDIQ','XII','R13',2,'hs658','ps658','','SR02',NULL,'islam',1,'A'),
(659,'XII-ATPH','ATPH','212210175','12146','SURYA','SYAHRIEL SURYA PERMANA','XII','R13',2,'hs659','ps659','','SR02',NULL,'islam',1,'A'),
(660,'XII-AKL','AKL','212210022','12147','NURMALASARI','ANISA NURMALASARI','XII','R13',2,'hs660','ps660','','SR02',NULL,'islam',1,'A'),
(661,'XII-AKL','AKL','212210027','12148','AURELIA','ATESA AURELIA','XII','R13',2,'hs661','ps661','','SR02',NULL,'islam',1,'A'),
(662,'XII-AKL','AKL','212210030','12149','AZNI','AZNI','XII','R13',2,'hs662','ps662','','SR02',NULL,'islam',1,'A'),
(663,'XII-AKL','AKL','212210033','12150','EKA','CANTIKA EKA PUTRI','XII','R13',2,'hs663','ps663','','SR02',NULL,'islam',1,'A'),
(664,'XII-AKL','AKL','212210035','12151','LISTIANI','CHINTYA LISTIANI','XII','R13',2,'hs664','ps664','','SR02',NULL,'islam',1,'A'),
(665,'XII-AKL','AKL','212210036','12152','WULANDARI','CINDI WULANDARI','XII','R13',2,'hs665','ps665','','SR02',NULL,'islam',1,'A'),
(666,'XII-AKL','AKL','212210040','12153','AYU','DEA AYU LESTARI','XII','R13',2,'hs666','ps666','','SR02',NULL,'islam',1,'A'),
(667,'XII-AKL','AKL','212210065','12154','FADIA','FINA FADIA','XII','R14',2,'hs667','ps667','','SR02',NULL,'islam',1,'A'),
(668,'XII-AKL','AKL','212210070','12155','GANISTIANI','GANISTIANI','XII','R14',2,'hs668','ps668','','SR02',NULL,'islam',1,'A'),
(669,'XII-AKL','AKL','212210072','12156','TRIYANI','GISNI TRIYANI','XII','R14',2,'hs669','ps669','','SR02',NULL,'islam',1,'A'),
(670,'XII-AKL','AKL','212210075','12157','AURA','HELSYA AURA FEBIANI','XII','R14',2,'hs670','ps670','','SR02',NULL,'islam',1,'A'),
(671,'XII-AKL','AKL','212210080','12158','WAHYU','IMAM WAHYU ILAHI','XII','R14',2,'hs671','ps671','','SR02',NULL,'islam',1,'A'),
(672,'XII-AKL','AKL','212210097','12159','SRIMULYANI','MANDA SRIMULYANI','XII','R14',2,'hs672','ps672','','SR02',NULL,'islam',1,'A'),
(673,'XII-AKL','AKL','212210102','12160','SAADATUS','MIA SAADATUS SOLIHA','XII','R14',2,'hs673','ps673','','SR02',NULL,'islam',1,'A'),
(674,'XII-AKL','AKL','212210103','12161','MINDASARI','MINDASARI','XII','R14',2,'hs674','ps674','','SR02',NULL,'islam',1,'A'),
(675,'XII-AKL','AKL','212210105','12162','CAHAYA','MONIKA CAHAYA PUTRI','XII','R14',2,'hs675','ps675','','SR02',NULL,'islam',1,'A'),
(676,'XII-AKL','AKL','212210107','12163','TAUFIK','MUHAMAD TAUFIK','XII','R14',2,'hs676','ps676','','SR02',NULL,'islam',1,'A'),
(677,'XII-AKL','AKL','212210195','12164','OKTAVIANI','NADIA OKTAVIANI','XII','R14',2,'hs677','ps677','','SR02',NULL,'islam',1,'A'),
(678,'XII-AKL','AKL','212210113','12165','URYANUL','NAIRA URYANUL AZILA SUPRIATNA','XII','R14',2,'hs678','ps678','','SR02',NULL,'islam',1,'A'),
(679,'XII-AKL','AKL','212210120','12166','NURAENI','NURAENI','XII','R14',2,'hs679','ps679','','SR02',NULL,'islam',1,'A'),
(680,'XII-AKL','AKL','212210126','12167','SOPIAH','PIA SOPIAH','XII','R14',2,'hs680','ps680','','SR02',NULL,'islam',1,'A'),
(681,'XII-AKL','AKL','212210127','12168','SANIA','RAHMA SANIA NISKA KURNIA','XII','R14',2,'hs681','ps681','','SR02',NULL,'islam',1,'A'),
(682,'XII-AKL','AKL','212210129','12169','RATHU','RAMONA RATHU LYOU','XII','R14',2,'hs682','ps682','','SR02',NULL,'islam',1,'A'),
(683,'XII-AKL','AKL','212210149','12170','RINA','RINA','XII','R14',2,'hs683','ps683','','SR02',NULL,'islam',1,'A'),
(684,'XII-AKL','AKL','212210151','12171','MELANI','RISKA MELANI','XII','R14',2,'hs684','ps684','','SR02',NULL,'islam',1,'A'),
(685,'XII-AKL','AKL','212210164','12172','KHANIA','SHELVI KHANIA AGUSTIN','XII','R14',2,'hs685','ps685','','SR02',NULL,'islam',1,'A'),
(686,'XII-AKL','AKL','212210165','12173','ADELIA','SHIVA ADELIA BADRIAH','XII','R14',2,'hs686','ps686','','SR02',NULL,'islam',1,'A'),
(687,'XII-AKL','AKL','212210166','12174','SRI','SILVIA SRI WULANDARI','XII','R14',2,'hs687','ps687','','SR02',NULL,'islam',1,'A'),
(688,'XII-AKL','AKL','212210194','12175','SISWANTI','SISWANTI','XII','R14',2,'hs688','ps688','','SR02',NULL,'islam',1,'A'),
(689,'XII-AKL','AKL','212210169','12176','BAROKATUL','SITI BAROKATUL ALAWIYAH','XII','R14',2,'hs689','ps689','','SR02',NULL,'islam',1,'A'),
(690,'XII-AKL','AKL','212210173','12177','PURNAMASARI','SUCI PURNAMASARI','XII','R14',2,'hs690','ps690','','SR02',NULL,'islam',1,'A');

/*Table structure for table `siswa_susulan` */

DROP TABLE IF EXISTS `siswa_susulan`;

CREATE TABLE `siswa_susulan` (
  `suId` int(11) NOT NULL AUTO_INCREMENT,
  `suIdSiswa` int(11) DEFAULT NULL COMMENT 'id siswa',
  `suKodeMapel` varchar(100) DEFAULT NULL COMMENT 'kode mata pelajaran',
  `suIdUjian` int(11) DEFAULT NULL COMMENT 'id ujian',
  `suNamaSiswa` varchar(255) DEFAULT NULL,
  `suNamaMapel` varchar(255) DEFAULT NULL,
  `suNamaUjian` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`suId`),
  KEY `suIdSiswa` (`suIdSiswa`),
  KEY `suIdUjian` (`suIdUjian`),
  CONSTRAINT `siswa_susulan_ibfk_1` FOREIGN KEY (`suIdSiswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `siswa_susulan_ibfk_2` FOREIGN KEY (`suIdUjian`) REFERENCES `ujian` (`id_ujian`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `siswa_susulan` */

/*Table structure for table `soal` */

DROP TABLE IF EXISTS `soal`;

CREATE TABLE `soal` (
  `id_soal` int(11) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(11) NOT NULL,
  `nomor` int(5) DEFAULT NULL,
  `soal` longblob DEFAULT NULL,
  `jenis` int(1) DEFAULT NULL,
  `pilA` longblob DEFAULT NULL,
  `pilB` longblob DEFAULT NULL,
  `pilC` longblob DEFAULT NULL,
  `pilD` longblob DEFAULT NULL,
  `pilE` longblob DEFAULT NULL,
  `jawaban` varchar(100) DEFAULT NULL,
  `file` longblob DEFAULT NULL,
  `file1` longblob DEFAULT NULL,
  `fileA` longblob DEFAULT NULL,
  `fileB` longblob DEFAULT NULL,
  `fileC` longblob DEFAULT NULL,
  `fileD` longblob DEFAULT NULL,
  `fileE` longblob DEFAULT NULL,
  `opsiMulti` int(1) DEFAULT 0 COMMENT 'jumlah total soal opsi',
  `point` int(3) DEFAULT 0,
  PRIMARY KEY (`id_soal`),
  KEY `id_mapel` (`id_mapel`),
  CONSTRAINT `soal_ibfk_1` FOREIGN KEY (`id_mapel`) REFERENCES `mapel` (`id_mapel`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1055 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `soal` */

insert  into `soal`(`id_soal`,`id_mapel`,`nomor`,`soal`,`jenis`,`pilA`,`pilB`,`pilC`,`pilD`,`pilE`,`jawaban`,`file`,`file1`,`fileA`,`fileB`,`fileC`,`fileD`,`fileE`,`opsiMulti`,`point`) values 
(1047,41,1,'Logam<br>besi tipis yang ‘oke1’ dilapisi “oke“<br> timah adalah<br>bahan untuk pembuatan….',1,'Logam',NULL,'Kaleng ',NULL,NULL,'C',NULL,NULL,NULL,'17393683612.png',NULL,NULL,NULL,0,0),
(1048,41,2,'Gambar di bawah keragaman muatan <br>nilai dalam prodak kerajinan <br>termasuk dalam produk ',1,'yang memiliki nilai','Fungsional','Informatif',NULL,NULL,'E',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0),
(1049,41,3,'Soal Benar dan Salah<br>Cek soal ',3,'BENAR','SALAH',NULL,NULL,NULL,'A',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0),
(1050,41,4,'Soal SETUJU ATAI TIDAK<br>Cek soal ',1,'SETUJU','TIDAK',NULL,NULL,NULL,'A',NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0),
(1051,41,5,'Soal PILIHAN KOMPLEK<br>Cek soal ',4,'Opsi A','Opsi B','Opsi C','Opsi D','Opsi E','A,B,C',NULL,NULL,NULL,NULL,NULL,NULL,NULL,5,0),
(1052,41,1,'Cara menyisipkan gambar dalam ms. Word dengan cara…',2,NULL,NULL,NULL,NULL,NULL,'',NULL,'17393683612.png',NULL,NULL,NULL,NULL,NULL,0,0),
(1053,41,2,'Ekstensi file yang dihasilkan Microsoft word adalah…',2,NULL,NULL,NULL,NULL,NULL,'',NULL,'17393683611.png',NULL,NULL,NULL,NULL,NULL,0,0),
(1054,41,6,'Soal PILIHAN KOMPLEK<br><br>Cek soal ',4,'Opsi A','Opsi B','Opsi C','','','A,B,C',NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,0);

/*Table structure for table `tahun` */

DROP TABLE IF EXISTS `tahun`;

CREATE TABLE `tahun` (
  `thId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id tahun',
  `thKode` varchar(50) DEFAULT NULL,
  `thNama` varchar(50) DEFAULT NULL,
  `thAktif` int(1) DEFAULT 1,
  PRIMARY KEY (`thId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `tahun` */

insert  into `tahun`(`thId`,`thKode`,`thNama`,`thAktif`) values 
(1,'2020','2020',0),
(2,'2021','2021',1);

/*Table structure for table `tb_block` */

DROP TABLE IF EXISTS `tb_block`;

CREATE TABLE `tb_block` (
  `id_block` int(11) NOT NULL AUTO_INCREMENT,
  `judul_block` varchar(50) DEFAULT NULL,
  `isi_block` varchar(100) DEFAULT NULL,
  `footer_block` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_block`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `tb_block` */

insert  into `tb_block`(`id_block`,`judul_block`,`isi_block`,`footer_block`) values 
(1,'Upssss !!!','Kamu di Block Karna Cantik @mryes','Segera Hubungi  @youngkq');

/*Table structure for table `telegram_bot` */

DROP TABLE IF EXISTS `telegram_bot`;

CREATE TABLE `telegram_bot` (
  `tlId` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id telegram',
  `tlIdBotTelegram` int(11) DEFAULT NULL COMMENT 'ID Bot Telegram',
  `tlChatId` varchar(255) DEFAULT NULL COMMENT 'Id Chat Grub Telegram',
  `tlNama` varchar(100) DEFAULT NULL,
  `tlKode` varchar(10) DEFAULT NULL COMMENT 'kode telegram untuk tabel ini',
  `tlIdGuru` int(11) DEFAULT NULL COMMENT 'id guru',
  `tlCreat_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `tlKelas` varchar(255) DEFAULT NULL,
  `tlLevel` varchar(20) DEFAULT NULL,
  `tlActive` int(1) DEFAULT 1,
  PRIMARY KEY (`tlId`),
  KEY `telegram_bot_ibfk_1` (`tlIdGuru`),
  KEY `tlIdBotTelelgram` (`tlIdBotTelegram`),
  CONSTRAINT `telegram_bot_ibfk_1` FOREIGN KEY (`tlIdGuru`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `telegram_bot_ibfk_2` FOREIGN KEY (`tlIdBotTelegram`) REFERENCES `bot_telegram` (`botId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `telegram_bot` */

insert  into `telegram_bot`(`tlId`,`tlIdBotTelegram`,`tlChatId`,`tlNama`,`tlKode`,`tlIdGuru`,`tlCreat_at`,`tlKelas`,`tlLevel`,`tlActive`) values 
(11,1,'0',NULL,NULL,1,'2021-03-27 14:33:54',NULL,NULL,1);

/*Table structure for table `token` */

DROP TABLE IF EXISTS `token`;

CREATE TABLE `token` (
  `id_token` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(6) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `masa_berlaku` time NOT NULL,
  PRIMARY KEY (`id_token`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `token` */

insert  into `token`(`id_token`,`token`,`time`,`masa_berlaku`) values 
(1,'SRGJCY','2025-02-11 09:27:37','00:15:00');

/*Table structure for table `total_sekolah_sinkron` */

DROP TABLE IF EXISTS `total_sekolah_sinkron`;

CREATE TABLE `total_sekolah_sinkron` (
  `tssId` int(11) NOT NULL AUTO_INCREMENT,
  `tssKode` varchar(20) DEFAULT NULL COMMENT 'kode sekolah',
  `tssNama` varchar(255) DEFAULT NULL COMMENT 'nama sekolah',
  `tssKepalaSekolah` varchar(255) DEFAULT NULL,
  `tssOpretator` varchar(255) DEFAULT NULL,
  `tssCreatedBy` timestamp NOT NULL DEFAULT current_timestamp(),
  `tssDateSinkron` datetime DEFAULT NULL COMMENT 'tanggal sinkron',
  `tssNamaSinkron` varchar(100) DEFAULT NULL COMMENT 'nama yg di sinkron',
  `tssJmlDataOk` varchar(50) DEFAULT NULL COMMENT 'jumlah data berhasil di snkron',
  `tssJmlDataNo` varchar(50) DEFAULT NULL COMMENT 'jumlah data gagal di sinkron',
  PRIMARY KEY (`tssId`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `total_sekolah_sinkron` */

insert  into `total_sekolah_sinkron`(`tssId`,`tssKode`,`tssNama`,`tssKepalaSekolah`,`tssOpretator`,`tssCreatedBy`,`tssDateSinkron`,`tssNamaSinkron`,`tssJmlDataOk`,`tssJmlDataNo`) values 
(17,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:27:17','2021-03-26 23:57:57','KELAS','1',''),
(18,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:27:35','2021-03-26 23:57:55','DATA_MASTER','1/3/3/2',''),
(19,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:30:58','2021-03-26 23:57:52','SISWA','123',''),
(20,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:31:00','2021-03-26 23:57:50','MAPEL','10',''),
(21,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:31:03','2021-03-26 23:57:48','BANK_SOAL','3',''),
(22,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 20:31:05','2021-03-26 23:57:45','SOAL','15',''),
(23,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-25 22:35:28','2021-03-26 23:57:43','JADWAL','1',''),
(24,'MKKSUS1','MKKS LAMPUNG TIMUR','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-03-27 11:08:16','2021-03-27 11:08:30','FILE_PENDUKUNG','5',''),
(25,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:52:40','2025-02-04 22:19:31','KELAS','3',''),
(26,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:52:43','2025-02-04 23:25:45','DATA_MASTER','2/25/2/14/5',''),
(27,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:52:47','2025-02-04 23:26:15','SISWA','690',''),
(28,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:53:36','2025-02-04 23:26:18','MAPEL','9',''),
(29,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:53:39','2025-02-04 23:26:21','BANK_SOAL','2',''),
(30,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:53:42','2025-02-04 23:26:25','SOAL','13',''),
(31,'CANDY','CANDY REDIS','NAMA KEPALA SEKOLAH','NAMA OPERATOR ','2021-07-15 10:53:45','2025-02-04 23:26:30','JADWAL','1','');

/*Table structure for table `tugas` */

DROP TABLE IF EXISTS `tugas`;

CREATE TABLE `tugas` (
  `id_tugas` int(11) NOT NULL AUTO_INCREMENT,
  `id_guru` int(11) DEFAULT NULL,
  `kelas` text DEFAULT NULL,
  `mapel` varchar(255) DEFAULT '0',
  `judul` varchar(50) DEFAULT '0',
  `tugas` longblob DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tgl_mulai` datetime NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  `tgl` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` int(11) DEFAULT 1,
  `kode_level` varchar(20) DEFAULT NULL,
  `tugas_siswa` text DEFAULT NULL,
  PRIMARY KEY (`id_tugas`),
  KEY `id_guru` (`id_guru`),
  CONSTRAINT `tugas_ibfk_1` FOREIGN KEY (`id_guru`) REFERENCES `pengawas` (`id_pengawas`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

/*Data for the table `tugas` */

insert  into `tugas`(`id_tugas`,`id_guru`,`kelas`,`mapel`,`judul`,`tugas`,`file`,`tgl_mulai`,`tgl_selesai`,`tgl`,`status`,`kode_level`,`tugas_siswa`) values 
(5,1,'a:1:{i:0;s:7:\"X-TKRO1\";}','TUGAS CONTOH','KERJAKAN TUGAS CONTOH INI','<p>OKE INI ADALAH TUGAS CONTOH SILAHKAN KERJAAKAN TUGAS INI</p>',NULL,'2025-02-05 18:00:00','2025-02-05 23:00:00','2025-02-05 21:47:03',1,'X',NULL);

/*Table structure for table `ujian` */

DROP TABLE IF EXISTS `ujian`;

CREATE TABLE `ujian` (
  `id_ujian` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID Ujian',
  `id_pk` varchar(10) NOT NULL COMMENT 'ID Jurusan',
  `id_guru` int(5) NOT NULL COMMENT 'ID Guru Mapel',
  `id_mapel` int(5) NOT NULL COMMENT 'ID Mata Pelajaran',
  `kode_ujian` varchar(100) DEFAULT NULL COMMENT 'Kode Ujian',
  `KodeMataPelajaran` varchar(100) DEFAULT NULL COMMENT 'kode mata pelajaran',
  `nama` varchar(100) NOT NULL COMMENT 'Kode Mapel / Bank Soal',
  `slagNama` varchar(100) DEFAULT NULL COMMENT 'Nama Mata Pelajaran',
  `jml_soal` int(5) NOT NULL,
  `jml_esai` int(5) NOT NULL,
  `bobot_pg` int(5) NOT NULL,
  `opsi` int(1) NOT NULL,
  `bobot_esai` int(5) NOT NULL,
  `tampil_pg` int(5) NOT NULL,
  `tampil_esai` int(5) NOT NULL,
  `lama_ujian` int(5) NOT NULL,
  `tgl_ujian` datetime NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  `waktu_ujian` time DEFAULT NULL,
  `selesai_ujian` time DEFAULT NULL,
  `level` varchar(5) NOT NULL,
  `kelas` longtext NOT NULL,
  `siswa` longtext DEFAULT NULL,
  `sesi` varchar(10) DEFAULT NULL,
  `acak` int(1) NOT NULL,
  `token` int(1) NOT NULL,
  `status` int(1) DEFAULT 0,
  `hasil` int(1) DEFAULT NULL,
  `kkm` int(10) DEFAULT NULL,
  `ulang` int(2) DEFAULT NULL,
  `tombol_selsai` int(1) unsigned zerofill DEFAULT 0,
  `acak_opsi` int(1) DEFAULT NULL,
  `history` int(1) DEFAULT 0,
  `status_reset` int(1) DEFAULT 0,
  `jenisSoalUjian` int(1) NOT NULL COMMENT '1 PG, 2 EAI, 3 PG ESAI',
  `soalAgama` int(1) DEFAULT 0 COMMENT 'jenis soal agama',
  `soalAgamaList` varchar(100) DEFAULT 'umum' COMMENT 'list soal agama',
  `soalPaket` varchar(10) DEFAULT 'A' COMMENT 'paket soal',
  `blokir` int(1) DEFAULT 1 COMMENT '1 aktif 0 tidak',
  PRIMARY KEY (`id_ujian`),
  KEY `nama` (`nama`),
  KEY `id_mapel` (`id_mapel`),
  CONSTRAINT `ujian_ibfk_2` FOREIGN KEY (`nama`) REFERENCES `mapel` (`nama`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `ujian` */

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
