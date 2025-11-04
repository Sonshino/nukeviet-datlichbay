<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$page_title = $lang_module['list_infolichkham']; // bạn có thể đặt lại trong ngôn ngữ module
$array = [];

// ============================
// LẤY DỮ LIỆU LỊCH KHÁM TỪ BẢNG _bacsi_datlichkham
// ============================
// Sửa ORDER BY date ASC để hiển thị theo ngày khám tăng dần
$sql = 'SELECT * FROM ' . NV_PREFIXLANG . '_bacsi_datlichkham ORDER BY date ASC';
$query = $db->query($sql);

while ($row = $query->fetch()) {
    $array[] = $row; // giữ thứ tự, không dùng id làm key nữa
}

// ============================
// KHỞI TẠO TEMPLATE
// ============================
$xtpl = new XTemplate('infolichkham.tpl', NV_ROOTDIR . '/themes/' . $global_config['admin_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);

// ============================
// HIỂN THỊ DỮ LIỆU
// ============================
if (!empty($array)) {
    foreach ($array as $value) {
        // Chuẩn hóa ngày
        if (!empty($value['date']) && strtotime($value['date']) !== false) {
            $value['date'] = nv_date('d/m/Y', strtotime($value['date']));
        } else {
            $value['date'] = '';
        }

        $xtpl->assign('DATA', $value);
        $xtpl->parse('main.loop');
    }
}

// Nếu không có dữ liệu
if (empty($array)) {
    $xtpl->parse('main.empty');
}

// ============================
// XUẤT NỘI DUNG RA GIAO DIỆN ADMIN
// ============================
$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
