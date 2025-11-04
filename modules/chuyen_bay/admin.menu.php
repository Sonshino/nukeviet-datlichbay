<?php

if (!defined('NV_ADMIN')) {
    exit('Stop!!!');
}

// $submenu['content'] = 'bacsi';
$submenu['main'] = 'Danh sách bác sĩ';
$submenu['add'] = 'Thêm mới bác sĩ';
// $submenu['delete'] = 'Xóa bác sĩ';
$submenu['infolichkham'] = 'Lịch sử lịch khám';
$submenu['datlichkhambacsi'] = 'Đặt lịch khám';

if (defined('NV_IS_SPADMIN')) {
    // $submenu['config'] = $lang_module['config'];
    // $submenu['config'] = 'Cấu hình';
}
