<?php    
    function insert($koneksi, $table,$data=null) {
        $command = 'INSERT INTO '.$table;
        $field = $value = null;
        foreach($data as $f => $v) {
            $field	.= ','.$f;
            $value	.= ", '".$v."'";
        }
        $command .=' ('.substr($field,1).')';
        $command .=' VALUES('.substr($value,1).')';
        $exec = mysqli_query($koneksi, $command); // or die(mysqli_error($koneksi))
        ($exec) ? $status = 'OK' : $status = 'NO';
        return $status;
    }
    function insertBackId($koneksi, $table, $data = null) {
      if (!$data || !is_array($data)) {
          return false; // Jika data kosong atau bukan array, return false
      }
  
      $command = "INSERT INTO `$table`";
      $fields = $values = [];
  
      foreach ($data as $f => $v) {
          $fields[] = "`" . $f . "`";
          $values[] = "'" . mysqli_real_escape_string($koneksi, $v) . "'";
      }
  
      $command .= " (" . implode(", ", $fields) . ") VALUES (" . implode(", ", $values) . ")";
  
      $exec = mysqli_query($koneksi, $command);
  
      if ($exec) {
          return mysqli_insert_id($koneksi); // Kembalikan ID terakhir yang diinsert
      } else {
          return false; // Jika gagal, kembalikan false
      }
  }
  

    
    function update($koneksi, $table,$data=null,$where=null) {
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
        $exec = mysqli_query($koneksi, $command);
        ($exec) ? $status = 'OK' : $status = mysqli_error($koneksi);
        return $status;
    }
    
    function delete($koneksi, $table,$where=null) {
        $command = 'DELETE FROM '.$table;
		if($where!=null) {
			$value = null;
			foreach($where as $f => $v) {
				$value .= "#".$f."='".$v."'";
			}
			$command .= ' WHERE '.substr($value,1);
			$command = str_replace('#',' AND ',$command);
		}
        $exec = mysqli_query($koneksi, $command);
        ($exec) ? $status = 'OK' : $status = 'NO';
        return $status;
    }
    
    function fetch($koneksi, $table,$where=null) {
        $command = 'SELECT * FROM '.$table;
		if($where!=null) {
			$value = null;
			foreach($where as $f => $v) {
				$value .= "#".$f."='".$v."'";
			}
			$command .= ' WHERE '.substr($value,1);
			$command = str_replace('#',' AND ',$command);
        }
        $sql = mysqli_query($koneksi, $command);
        $exec = mysqli_fetch_assoc($sql);
        return $exec;
    }
    
    function select($koneksi, $table,$where=null,$order=null,$limit=null) {
        $command = 'SELECT * FROM '.$table;
        if($where!=null) {
            $value = null;
            foreach($where as $f => $v) {
                $value .= "#".$f."='".$v."'";
            }
            $command .= ' WHERE '.substr($value,1);
            $command = str_replace('#',' AND ',$command);
        }
        ($order!=null) ? $command .= ' ORDER BY '.$order :null;
        ($limit!=null) ? $command .= ' LIMIT '.$limit :null;
        $result = array();
        $sql = mysqli_query($koneksi, $command);
        while($field = mysqli_fetch_assoc($sql)) {
            $result[] = $field;
        }
        return $result;
    }
    function selectIdSoalUntukUjian($koneksi, $table) {
        $command = 'SELECT id_soal FROM '.$table;
        $result = array();
        $sql = mysqli_query($koneksi, $command);
        while($field = mysqli_fetch_assoc($sql)) {
            $result[] = $field;
        }
        return $result;
    }
    function selectIn($koneksi, $table, $where = null, $order = null, $limit = null) {
        $command = 'SELECT * FROM ' . $table;
        if ($where != null) {
            $value = [];
            foreach ($where as $f => $v) {
                if (is_array($v)) {
                    $value[] = $f . " IN ('" . implode("','", $v) . "')";
                } else {
                    $value[] = $f . "='" . $v . "'";
                }
            }
            $command .= ' WHERE ' . implode(' AND ', $value);
        }
        ($order != null) ? $command .= ' ORDER BY ' . $order : null;
        ($limit != null) ? $command .= ' LIMIT ' . $limit : null;
    
        $result = [];
        $sql = mysqli_query($koneksi, $command);
        while ($field = mysqli_fetch_assoc($sql)) {
            $result[] = $field;
        }
        return $result;
    }
    
	
    function selectSoalPgBsMc($koneksi, $table, $where = null, $order = null, $limit = null) {
        // Mulai dengan query dasar
        $command = 'SELECT * FROM ' . $table;
    
        // Jika ada kondisi where
        if ($where != null) {
            $conditions = array();
            foreach ($where as $field => $value) {
                $conditions[] = $field . " = '" . $value . "'";
            }
            // Gabungkan kondisi where dengan AND
            $whereClause = implode(' AND ', $conditions);
            $command .= ' WHERE (' . $whereClause . ') AND (jenis IN (1, 3, 4, 5))';
        } else {
            // Jika tidak ada kondisi where, hanya filter berdasarkan jenis
            $command .= ' WHERE jenis IN (1, 3, 4, 5)';
        }
    
        // Tambahkan ORDER BY jika ada
        if ($order != null) {
            $command .= ' ORDER BY ' . $order;
        }
    
        // Tambahkan LIMIT jika ada
        if ($limit != null) {
            $command .= ' LIMIT ' . $limit;
        }
    
        // Eksekusi query
        $result = array();
        $sql = mysqli_query($koneksi, $command);
    
        // Ambil hasil query
        while ($field = mysqli_fetch_assoc($sql)) {
            $result[] = $field;
        }
    
        return $result;
    }
    
    
    function rowcount($koneksi, $table,$where=null) {
        $command = 'SELECT * FROM '.$table;
		if($where!=null) {
			$value = null;
			foreach($where as $f => $v) {
				$value .= "#".$f."='".$v."'";
			}
			$command .= ' WHERE '.substr($value,1);
			$command = str_replace('#',' AND ',$command);
		}
        $exec = mysqli_num_rows(mysqli_query($koneksi, $command));
        return $exec;
    }
    
    function truncate($koneksi, $table) {
        $command = 'TRUNCATE '.$table;
        $exec = mysqli_query($koneksi, $command);
        ($exec) ? $status = 'OK' : $status = 'NO';
        return $status;
    }