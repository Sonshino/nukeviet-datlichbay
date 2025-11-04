<?php

if (!defined('NV_ADMIN') or !defined('NV_MAINFILE')) {
    exit('Stop!!!');
}

$module_version = [
    'name' => 'bacsi',
    'modfuncs' => 'main,datlichkhambacsi',
    'is_sysmod' => 0,
    'virtual' => 1,
    'version' => '4.5.06',
    'date' => 'Saturday, July 20, 2024 4:00:00 PM GMT+07:00',
    'author' => 'bakugo <cyeng1804@gmail.com>',
    'note' => '',
    'uploads_dir' => [
        $module_upload
    ]
];
