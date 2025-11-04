<?php

if (!defined('NV_IS_MOD_DATLICHKHAM')) {
    exit('Stop!!!');
}

function nv_datlichkham_list($array_data)
{
    global $module_name, $lang_module, $lang_global, $module_info, $meta_property, $client_info, $page_config, $global_config;

    $xtpl = new XTemplate('main.tpl', NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_info['module_theme']);
    $xtpl->assign('LANG', $lang_module);
    $xtpl->assign('GLANG', $lang_global);

    if (!empty($array_data)) {
    foreach ($array_data as $value) {
        if (!is_numeric($value['date'])) {
            $value['date'] = strtotime($value['date']);
        }
        $value['date'] = nv_date('d/m/Y', $value['date']);

        $xtpl->assign('DATA', $value);
        $xtpl->parse('main.loop');
    }
}

    $xtpl->parse('main');

    return $xtpl->text('main');
}
