<?php
function displayFile($file, $homeurl, $image, $audio) {
    if ($file <> '') {
        $ext = pathinfo($file, PATHINFO_EXTENSION);
        if (in_array($ext, $image)) {
            echo "<a data-id='$file' class='foto_click' href='#' data-toggle='modal' data-target='#modalfoto' style='display:inline-block'>
                    <img src='$homeurl/files/$file' style='width: 20%; height: auto;' class='img-responsive'/>
                  </a>";
        } elseif (in_array($ext, $audio)) {
            echo "<audio controls='controls'>
                    <source src='$homeurl/files/$file' type='audio/$ext' style='width:100%;'/>
                    Your browser does not support the audio tag.
                  </audio>";
        } else {
            echo "File tidak didukung!";
        }
    }
}
// Display file pertama
displayFile($data->file, $homeurl, $image, $audio);
// Display soal
echo "<div class='soaltanya' id='soaltanya'>" . $data->soal . "</div>";

// Display file kedua
displayFile($data->file1, $homeurl, $image, $audio);
?>