<?php
function renderOption($id_soal, $label, $labelOpsi, $text, $file, $homeurl, $image, $audio) {
    ?>
    <tr>
        <td class='width_td'>
            <label class='container'>
                <input class='jawab' id='radio-<?= $id_soal ?>-<?= $label ?>' type='radio' value='<?= $label ?>' name='jawab<?= $id_soal ?>'>
                <span class='checkmark'><center><?= $labelOpsi ?></center></span>
            </label>
        </td>
        <td>
            <span class='soal'><?= $text ?></span>
            <?php
            if ($file) {
                $ext = pathinfo($file, PATHINFO_EXTENSION);
                if (in_array($ext, $image)) {
                    ?>
                    <a data-id='<?= $file ?>' class='foto_click' href='#' data-toggle='modal' data-target='#modalfoto' style='display:inline-block'>
                        <img src='<?= $homeurl ?>/files/<?= $file ?>' class='img-responsive' style='width: 20%; height: auto;'/>
                    </a>
                    <?php
                } elseif (in_array($ext, $audio)) {
                    ?>
                    <audio controls><source src='<?= $homeurl ?>/files/<?= $file ?>' type='audio/<?= $ext ?>'/>Your browser does not support the audio tag.</audio>
                    <?php
                } else {
                    echo "File tidak didukung!";
                }
            }
            ?>
        </td>
    </tr>
    <?php
}
$optionLabels = ['X', 'X'];
$options = [
    ['label' => 'A', 'text' => $data->pilA, 'file' => $data->fileA],
    ['label' => 'B', 'text' => $data->pilB, 'file' => $data->fileB]
];
if ($acak_opsi == 1) {
    shuffle($options);
  }
foreach ($options as $index => $option) {
    renderOption($data->id_soal, $option['label'], $optionLabels[$index], $option['text'], $option['file'], $homeurl, $image, $audio);
}