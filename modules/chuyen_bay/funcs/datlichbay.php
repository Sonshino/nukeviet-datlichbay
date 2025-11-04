<?php
if (!defined('NV_SYSTEM')) die('Stop!!!');

$page_title = 'Đặt lịch khám';
$row = [];

// Lấy danh sách khoa
$list_khoa = $db->query("SELECT DISTINCT khoa FROM " . NV_PREFIXLANG . "_bacsi ORDER BY khoa ASC")->fetchAll(PDO::FETCH_COLUMN);

// AJAX: Lấy bác sĩ theo khoa
if ($nv_Request->isset_request('ajax_khoa', 'get')) {
    $khoa = $nv_Request->get_title('ajax_khoa', 'get', '');
    $sth = $db->prepare("SELECT name FROM " . NV_PREFIXLANG . "_bacsi WHERE khoa = :khoa");
    $sth->bindParam(':khoa', $khoa, PDO::PARAM_STR);
    $sth->execute();
    nv_jsonOutput($sth->fetchAll(PDO::FETCH_COLUMN)); // Trả JSON chuẩn
}

// Xử lý submit form
if ($nv_Request->isset_request('submit1', 'post')) {
    $row['namebn'] = nv_substr($nv_Request->get_title('namebn', 'post', ''), 0, 250);
    $row['disease'] = nv_substr($nv_Request->get_title('disease', 'post', ''), 0, 250);
    $row['name']    = nv_substr($nv_Request->get_title('name', 'post', ''), 0, 250);
    $row['sdtbn']   = nv_substr($nv_Request->get_title('sdtbn', 'post', ''), 0, 20);
    $row['date']    = $nv_Request->get_title('date', 'post', '') ?: date('Y-m-d');

    if (empty($row['namebn']) || empty($row['disease']) || empty($row['name']) || empty($row['sdtbn'])) {
        $error = 'Vui lòng nhập đầy đủ thông tin!';
    } else {
        $sth = $db->prepare('INSERT INTO ' . NV_PREFIXLANG . '_bacsi_datlichkham 
            (namebn,disease,name,date,sdtbn) VALUES (:namebn,:disease,:name,:date,:sdtbn)');
        foreach ($row as $k=>$v) $sth->bindValue(':'.$k, $v);
        if ($sth->execute()) {
            $success = 'Đặt lịch thành công!';
            $row = [];
        } else {
            $error = 'Lỗi khi lưu dữ liệu!';
        }
    }
}

// Gán biến Nukeviet cho template
$xtpl = new XTemplate('datlichkhambacsi.tpl', NV_ROOTDIR . '/themes/' . $module_info['template'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);
$xtpl->assign('NV_BASE_SITEURL', NV_BASE_SITEURL);
$xtpl->assign('NV_LANG_VARIABLE', NV_LANG_VARIABLE);
$xtpl->assign('NV_LANG_DATA', NV_LANG_DATA);
$xtpl->assign('NV_NAME_VARIABLE', NV_NAME_VARIABLE);
$xtpl->assign('NV_OP_VARIABLE', NV_OP_VARIABLE);

// Lỗi/Success
if (!empty($error)) { $xtpl->assign('ERROR', $error); $xtpl->parse('main.error'); }
if (!empty($success)) { $xtpl->assign('SUCCESS', $success); $xtpl->parse('main.success'); }

// Gán danh sách khoa
foreach ($list_khoa as $khoa) {
    $xtpl->assign('KHOA', $khoa);
    $xtpl->parse('main.khoa_loop');
}

// Gán dữ liệu cũ nếu có
if (!empty($row)) $xtpl->assign('DATA', $row);

$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_site_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
