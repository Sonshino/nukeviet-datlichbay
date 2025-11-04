<?php

if (!defined('NV_IS_MOD_DATLICHKHAM')) {
    exit('Stop!!!');
}

$array_data = [];

$query = $db->query('SELECT * FROM '. NV_PREFIXLANG . '_datlichkham');
while ($row = $query->fetch()) {
    $array_data[$row['id']] = $row;
}
$contents = nv_datlichkham_list($array_data);

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
