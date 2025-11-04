<?php


if (!defined('NV_ADMIN')) {
    exit('Stop!!!');
}

$submenu['content'] = 'datlichkham';
$submenu['add'] = 'Thêm lịch đặt';

if (defined('NV_IS_SPADMIN')) {
    $submenu['config'] = $lang_module['config'];
}
