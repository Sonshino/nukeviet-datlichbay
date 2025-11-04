<?php

// Bước 1: Chặn truy cập trực tiếp file PHP
if (!defined('NV_SYSTEM')) die('Stop!!!');

// Bước 2: Include mainfile nếu chưa include
if (!defined('NV_MAINFILE')) {
    include_once __DIR__ . '/../../includes/mainfile.php';
}

global $user_info;

// Bước 3: Kiểm tra đăng nhập front-end
if (!nv_is_user()) {
    // Chuyển hướng về login nếu chưa đăng nhập
    nv_redirect_location(NV_BASE_SITEURL . 'index.php?' 
        . NV_LANG_VARIABLE . '=' . NV_LANG_DATA 
        . '&' . NV_NAME_VARIABLE . '=user&' . NV_OP_VARIABLE . '=login');
    exit();
}

// ============================
// PHẦN CODE CỦA MODULE GIỮ NGUYÊN
// ============================

// Tiêu đề trang
$page_title = $lang_module['list_addlichkham'];
$row = [];

// Lấy danh sách khoa
$sql = "SELECT DISTINCT khoa FROM " . NV_PREFIXLANG . "_bacsi ORDER BY khoa ASC";
$list_khoa = $db->query($sql)->fetchAll(PDO::FETCH_COLUMN);

// Xử lý AJAX
if ($nv_Request->isset_request('ajax_khoa', 'get')) {
    $khoa = $nv_Request->get_title('ajax_khoa', 'get', '');
    $sql = "SELECT name FROM " . NV_PREFIXLANG . "_bacsi WHERE khoa = :khoa";
    $sth = $db->prepare($sql);
    $sth->bindParam(':khoa', $khoa, PDO::PARAM_STR);
    $sth->execute();
    $list_bacsi = $sth->fetchAll(PDO::FETCH_COLUMN);
    nv_jsonOutput($list_bacsi);
}

// Xử lý lưu dữ liệu form
if ($nv_Request->isset_request('submit1', 'post')) {
    $row['namebn'] = nv_substr($nv_Request->get_title('namebn', 'post', ''), 0, 250);
    $row['disease'] = nv_substr($nv_Request->get_title('disease', 'post', ''), 0, 250);
    $row['name'] = nv_substr($nv_Request->get_title('name', 'post', ''), 0, 250);
    $row['sdtbn'] = nv_substr($nv_Request->get_title('sdtbn', 'post', ''), 0, 20);

    $date_input = $nv_Request->get_title('date', 'post', '');
    if (!empty($date_input)) {
        if (strpos($date_input, '/') !== false) {
            $parts = explode('/', $date_input);
            $row['date'] = (count($parts) === 3)
                ? $parts[2] . '-' . $parts[1] . '-' . $parts[0]
                : date('Y-m-d');
        } else {
            $row['date'] = $date_input;
        }
    } else {
        $row['date'] = date('Y-m-d');
    }

    if (empty($row['namebn']) || empty($row['disease']) || empty($row['name']) || empty($row['sdtbn'])) {
        $error = $lang_module['error_required'];
    } else {
        $_sql = 'INSERT INTO ' . NV_PREFIXLANG . '_bacsi_datlichkham 
            (namebn, disease, name, date, sdtbn) 
            VALUES (:namebn, :disease, :name, :date, :sdtbn)';

        $sth = $db->prepare($_sql);
        foreach ($row as $key => $val) {
            $sth->bindValue(':' . $key, $val);
        }

        if ($sth->execute()) {
            nv_redirect_location(NV_BASE_SITEURL . 'index.php?' 
                . NV_LANG_VARIABLE . '=' . NV_LANG_DATA 
                . '&' . NV_NAME_VARIABLE . '=' . $module_name 
                . '&' . NV_OP_VARIABLE . '=infolichkham');
        } else {
            $error = $lang_module['error_save'];
        }
    }
}

// Hiển thị form
$xtpl = new XTemplate('datlichkhambacsi.tpl', NV_ROOTDIR . '/themes/' . $global_config['site_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);

if (!empty($error)) {
    $xtpl->assign('ERROR', $error);
    $xtpl->parse('main.error');
}

foreach ($list_khoa as $khoa) {
    $xtpl->assign('KHOA', $khoa);
    $xtpl->parse('main.khoa_loop');
}

if (!empty($row)) {
    $xtpl->assign('DATA', $row);
}

$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo $contents;
include NV_ROOTDIR . '/includes/footer.php';
