
<div id="myModal" class="modal fade" role="dialog">
	  <div class="modal-dialog modal-lg">
	    <div class="modal-content">
	      <div class="modal-header">
	        <button type="button" class="close" data-dismiss="modal">&times;</button>
	        <h4 class="modal-title">Daftar Soal</h4>
	      </div>
	      <div class="modal-body">
	        <?php 
	        $no=1; $noo=0; 
	        
	        foreach ($arrayGabung as $valuee){  
	          $getIdSoal2=array(
	            'idsoal'=>$valuee,
	          );
	        ?>
	        <button onclick="loadsoalpg(<?= $noo++; ?>,1)" class='daftarsoal<?= $valuee; ?> btn btn-app' id="sola-id-daftar-<?= $valuee; ?>" 
					data-id="<?= $valuee; ?>" 
					style="min-width:50px;height:50px;border-radius:10px;border:solid black;font-size:medium;" ><?= $no++;?><span id='jawabtemp-daftar<?= $valuee; ?>' class='badge bg-green' style="font-size:medium"></span></button>
	        <input value="" type="hidden" id="cekjawaban<?= $valuee; ?>" name="cekjawaban<?= $valuee; ?>" >
	        <script type="text/javascript">
	          <?php //-------load jawaban pada daftar soal saat refres atau ganti soal ---------------- ?>
	            $(document).ready(function(){
	              var jawabs_cek2 = JSON.parse(localStorage.getItem("jwbesai"));
	              var id_soal_cek2 = "<?= $valuee ?>";

	              var ragu = JSON.parse(localStorage.getItem("ragu"));
	              var idragu =0;
	              var style ="";
              	<?php //tombol ragu pada daftar soal ?>
                  $.each(ragu, function(index, objragu){
                    if(id_soal_cek2 == objragu.idsoal){
                      idragu = 1;
                    }
                  });

                  if(idragu > 0 ){
                    style = 'background:#00a65a; color:white; min-width:50px;height:50px;border-radius:10px;border:solid black;font-size:medium;"';
                  }
                  else{
                    style = 'background:#ffe08a;min-width:50px;height:50px;border-radius:10px;border:solid black;font-size:medium;"';
                  }
                <?php //end tombol ragu pada daftar soal ?>

	              $.each(jawabs_cek2, function(index, obje){
	                if(id_soal_cek2 == obje.idsoal){
	                    $(".daftarsoal"+obje.idsoal).attr('style',style);
	                    $("#cekjawaban"+obje.idsoal).val("1"); 
	                }
	              });
	              //---pg------------------------
	              var jawabs_cek2 = JSON.parse(localStorage.getItem("jwbs"));
								$.each(jawabs_cek2, function(index, obje){
									if(id_soal_cek2 == obje.idsoal){
										if(obje.jawaban == "A"){
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr('style',style);
											$("#cekjawaban"+obje.idsoal).val("A");
										}
										else if(obje.jawaban == "B"){
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr('style',style);
											$("#cekjawaban"+obje.idsoal).val("B");
										}
										else if(obje.jawaban == "C"){
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr('style',style);
											$("#cekjawaban"+obje.idsoal).val("C");
										}
										else if(obje.jawaban == "D"){
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr('style',style);
											$("#cekjawaban"+obje.idsoal).val("D");
										}
										else if(obje.jawaban == "E"){
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr('style',style);
											$("#cekjawaban"+obje.idsoal).val("E");
										}
										else{
											$("#jawabtemp-daftar"+obje.idsoal).html('<i class="fa fa-check"></i>');
											$(".daftarsoal"+obje.idsoal).attr("style",style);
											$("#cekjawaban"+obje.idsoal).val("Z");
										}
									}
								});

	            });
	          <?php //-------load jawaban pada daftar soal saat refres atau ganti soal ---------------- ?>
	        </script>
	        <?php $getIdSoal[]=$getIdSoal2;  } //end if
	        ?>
	        <script type="text/javascript">
	          localStorage.setItem("daftaridsoal",JSON.stringify(<?= json_encode($getIdSoal) ?>));
	        </script>
	        <?php //but pindah soal secara daftar soal ?>
	      </div>
	      <div class="modal-footer">
	        <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
	      </div>
	    </div>
	  </div>
	</div>