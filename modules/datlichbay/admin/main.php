<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$page_title = $lang_module['list'];
$array = [];

// Gọi CSDL để lấy dữ liệu
$query = $db->query('SELECT * FROM ' . NV_PREFIXLANG . '_datlichkham');
while ($row = $query->fetch()) {
    $array[$row['id']] = $row;
}

$xtpl = new XTemplate('main.tpl', NV_ROOTDIR . '/themes/' . $global_config['module_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);

// Hiển thị dữ liệu
if (!empty($array)) {
    foreach ($array as $value) {
        // ✅ Sửa lỗi hiển thị ngày
        if (!empty($value['date']) && strtotime($value['date']) !== false) {
            $value['date'] = nv_date('d/m/Y', strtotime($value['date']));
        } else {
            $value['date'] = '';
        }

        $xtpl->assign('DATA', $value);
        $xtpl->parse('main.loop');
    }
}

$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
