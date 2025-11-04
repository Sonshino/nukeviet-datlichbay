<?php
if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$page_title = $lang_module['list_adddoctor'];

// Lấy ID nếu có (trường hợp sửa)
$id = $nv_Request->get_int('id', 'get,post', 0);
$row = [
    'name' => '',
    'khoa' => '',
    'SDT' => ''
];


// Nếu có ID thì lấy dữ liệu cũ từ CSDL
if ($id > 0) {
    $sql = 'SELECT * FROM ' . NV_PREFIXLANG . '_bacsi WHERE id=' . $id;
    $result = $db->query($sql);
    $row = $result->fetch(PDO::FETCH_ASSOC);
    if (empty($row)) {
        die('Không tìm thấy bản ghi cần sửa.');
    }

    $row['SDT'] = isset($row['SDT']) ? $row['SDT'] : (isset($row['sdt']) ? $row['sdt'] : '');
}

// Nếu người dùng bấm nút Lưu
if ($nv_Request->isset_request('submit1', 'post')) {
    $row['name'] = nv_substr($nv_Request->get_title('name', 'post', ''), 0, 250);
    $row['khoa'] = nv_substr($nv_Request->get_title('khoa', 'post', ''), 0, 250);
    $row['SDT'] = nv_substr($nv_Request->get_title('SDT', 'post', ''), 0, 250);

    if ($id > 0) {
        // Cập nhật dữ liệu
        $_sql = 'UPDATE ' . NV_PREFIXLANG . '_bacsi
                 SET name = :name, khoa = :khoa, SDT = :SDT 
                 WHERE id = :id';
        $sth = $db->prepare($_sql);
        $sth->bindParam(':id', $id, PDO::PARAM_INT);
    } else {
        // Thêm mới
        $_sql = 'INSERT INTO ' . NV_PREFIXLANG . '_bacsi (khoa,name,  SDT) 
                 VALUES (:name, :khoa, :SDT)';
        $sth = $db->prepare($_sql);
    }

    $sth->bindParam(':name', $row['name'], PDO::PARAM_STR);
    $sth->bindParam(':khoa', $row['khoa'], PDO::PARAM_STR);
    $sth->bindParam(':SDT', $row['SDT'], PDO::PARAM_STR);
    $exe = $sth->execute();

    if ($exe) {
        nv_redirect_location(NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA . 
            '&' . NV_NAME_VARIABLE . '=' . $module_name . 
            '&' . NV_OP_VARIABLE . '=main');
    } else {
        die('Không thể lưu dữ liệu.');
    }
}

$xtpl = new XTemplate('add.tpl', NV_ROOTDIR . '/themes/' . $global_config['module_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);
$xtpl->assign('DATA', $row);

$xtpl->parse('main');
$contents = $xtpl->text('main');

include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
