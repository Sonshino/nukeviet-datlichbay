<?php

if (!defined('NV_IS_MOD_BACSI')) {
    exit('Stop!!!');
}

$array_data = [];

$query = $db->query('SELECT * FROM '. NV_PREFIXLANG . '_bacsi');
while ($row = $query->fetch()) {
    $array_data[$row['id']] = $row;
}

$contents = nv_bacsi_list($array_data);

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
