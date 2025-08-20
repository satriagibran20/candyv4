<?php
function displayOption($data, $option, $optionLabel, $label, $fileKey, $homeurl, $image, $audio) {
    $file = $data->$fileKey;
    $id = $data->id_soal;
    ?>
    <tr>
        <td class="width_td">
            <label class="container">
                <input class="jawab" id="radio-<?= $id ?>-<?= $option ?>" type="radio" value="<?= $option ?>" name='jawab<?= $id ?>' id='<?= $option ?>'>
                <span class="checkmark"><center><?= $optionLabel ?></center></span>
            </label>
        </td>
        <td>
            <span class='soal'><?= $data->$label ?></span>
            <?php if ($file <> '') : 
                $ext = pathinfo($file, PATHINFO_EXTENSION);
                if (in_array($ext, $image)) : ?>
                    <a data-id='<?= $file ?>' class='foto_click' href='#' data-toggle='modal' data-target='#modalfoto' style='display:inline-block'>
                        <img src='<?= $homeurl ?>/files/<?= $file ?>' style='width: 20%; height: auto;' class='img-responsive' style='width:250px;'/>
                    </a>
                <?php elseif (in_array($ext, $audio)) : ?>
                    <audio controls='controls'>
                        <source src='<?= $homeurl ?>/files/<?= $file ?>' type='audio/<?= $ext ?>' style='width:100%;'/>
                        Your browser does not support the audio tag.
                    </audio>
                <?php else : ?>
                    File tidak didukung!
                <?php endif; 
            endif; ?>
        </td>
    </tr>
    <?php
}
// Buat daftar opsi
$options = [
    ['option' => 'A', 'label' => 'pilA', 'fileKey' => 'fileA'],
    ['option' => 'B', 'label' => 'pilB', 'fileKey' => 'fileB'],
    ['option' => 'C', 'label' => 'pilC', 'fileKey' => 'fileC']
];
// Tambahkan opsi D dan E jika diperlukan
if ($opsi == 4 || $opsi == 5) {
    $options[] = ['option' => 'D', 'label' => 'pilD', 'fileKey' => 'fileD'];
}
if ($opsi == 5) {
    $options[] = ['option' => 'E', 'label' => 'pilE', 'fileKey' => 'fileE'];
}
if ($acak_opsi == 1) {
    shuffle($options);
}
// Buat array label teracak
$optionLabels = ['A', 'B', 'C', 'D', 'E'];
// Mapping opsi dengan label yang diacak
foreach ($options as $index => $opt) {
    displayOption($data, $opt['option'], $optionLabels[$index], $opt['label'], $opt['fileKey'], $homeurl, $image, $audio);
}