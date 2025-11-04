<?php

if (!defined('NV_SYSTEM')) {
    exit('Stop!!!');
}

define('NV_IS_MOD_BACSI', true);

$allow_func = ['main', 'datlichkhambacsi'];

$submenu['main'] = 'Danh sách bác sĩ';
$submenu['datlichkhambacsi'] = 'Đặt lịch khám';
