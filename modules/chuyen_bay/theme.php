<?php

if (!defined('NV_IS_MOD_BACSI')) {
    exit('Stop!!!');
}

function nv_bacsi_list($array_data)
{
    global $module_name, $lang_module, $lang_global, $module_info;

    $xtpl = new XTemplate('main.tpl', NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_name);
    $xtpl->assign('LANG', $lang_module);
    $xtpl->assign('GLANG', $lang_global);

    if (!empty($array_data)) {
        foreach ($array_data as $value) {
            $value['url_edit'] = nv_url_rewrite(
                NV_BASE_SITEURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . '&' .
                NV_NAME_VARIABLE . '=' . $module_name . '&' .
                NV_OP_VARIABLE . '=add&id=' . $value['id'],
                true
            );

            $xtpl->assign('DATA', $value);
            $xtpl->parse('main.loop');
        }
    }

    $xtpl->parse('main');
    return $xtpl->text('main');
}

function nv_datlichkham_list($array_data)
{
    global $module_name, $lang_module, $lang_global, $module_info;

    $xtpl = new XTemplate('datlichkham.tpl', NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_name);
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
