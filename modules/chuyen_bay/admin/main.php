<?php
if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$page_title = $lang_module['list'];
$array = [];

// Lấy danh sách dữ liệu
$query = $db->query('SELECT * FROM ' . NV_PREFIXLANG . '_bacsi ORDER BY id ASC');
while ($row = $query->fetch()) {
    $array[$row['id']] = $row;
}

$xtpl = new XTemplate('main.tpl', NV_ROOTDIR . '/themes/' . $global_config['module_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);

// Hiển thị dữ liệu
if (!empty($array)) {
    $stt = 1; // ✅ Thêm dòng này để tạo biến đếm STT
    foreach ($array as $value) {
        $value['stt'] = $stt++; // ✅ Gán STT cho từng dòng

        // Link sửa
        $value['url_edit'] = NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . $module_name . '&' . NV_OP_VARIABLE . '=add&id=' . $value['id'];
        // Link xóa
        $value['url_delete'] = NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' . NV_NAME_VARIABLE . '=' . $module_name . '&' . NV_OP_VARIABLE . '=delete&id=' . $value['id'];

        $xtpl->assign('DATA', $value);
        $xtpl->parse('main.loop');
    }
}


$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
