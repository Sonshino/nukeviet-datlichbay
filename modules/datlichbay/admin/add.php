<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$page_title = $lang_module['list'];
$row = [];

// ============================
// LẤY DANH SÁCH KHOA TỪ MODULE BÁC SĨ
// ============================
$sql = "SELECT DISTINCT khoa FROM " . NV_PREFIXLANG . "_bacsi";
$list_khoa = $db->query($sql)->fetchAll(PDO::FETCH_COLUMN);

// ============================
// XỬ LÝ AJAX LẤY DANH SÁCH BÁC SĨ THEO KHOA
// ============================
if ($nv_Request->isset_request('ajax_khoa', 'get')) {
    $khoa = $nv_Request->get_title('ajax_khoa', 'get', '');
    $sql = "SELECT name FROM " . NV_PREFIXLANG . "_bacsi WHERE khoa = :khoa";
    $sth = $db->prepare($sql);
    $sth->bindParam(':khoa', $khoa, PDO::PARAM_STR);
    $sth->execute();
    $list_bacsi = $sth->fetchAll(PDO::FETCH_COLUMN);
    nv_jsonOutput($list_bacsi); // Trả JSON cho fetch()
}

// ============================
// XỬ LÝ LƯU DỮ LIỆU FORM
// ============================
if ($nv_Request->isset_request('submit1', 'post')) {
    $row['namebn'] = nv_substr($nv_Request->get_title('namebn', 'post', ''), 0, 250);
    $row['disease'] = nv_substr($nv_Request->get_title('disease', 'post', ''), 0, 250);
    $row['name'] = nv_substr($nv_Request->get_title('name', 'post', ''), 0, 250);
    $row['sdtbn'] = nv_substr($nv_Request->get_title('sdtbn', 'post', ''), 0, 250);

    // Xử lý ngày hẹn (chuyển về đúng định dạng MySQL YYYY-MM-DD)
    $date_input = $nv_Request->get_title('date', 'post', '');

if (!empty($date_input)) {
    // Trường hợp trình duyệt gửi theo dạng DD/MM/YYYY (thường gặp trên máy Việt)
    if (strpos($date_input, '/') !== false) {
        $parts = explode('/', $date_input);
        if (count($parts) === 3) {
            $row['date'] = $parts[2] . '-' . $parts[1] . '-' . $parts[0]; // YYYY-MM-DD
        } else {
            $row['date'] = date('Y-m-d');
        }
    } else {
        // Trường hợp trình duyệt gửi sẵn dạng YYYY-MM-DD
        $row['date'] = $date_input;
    }
} else {
    $row['date'] = date('Y-m-d'); // Nếu trống, mặc định là hôm nay
}


    // Câu lệnh SQL thêm dữ liệu
    $_sql = 'INSERT INTO ' . NV_PREFIXLANG . '_' . $module_data . ' 
            (namebn, disease, name, date, sdtbn) 
            VALUES (:namebn, :disease, :name, :date, :sdtbn)';

    $sth = $db->prepare($_sql);
    $sth->bindParam(':namebn', $row['namebn'], PDO::PARAM_STR);
    $sth->bindParam(':disease', $row['disease'], PDO::PARAM_STR);
    $sth->bindParam(':name', $row['name'], PDO::PARAM_STR);
    $sth->bindParam(':date', $row['date'], PDO::PARAM_STR);
    $sth->bindParam(':sdtbn', $row['sdtbn'], PDO::PARAM_STR);

    $exe = $sth->execute();

    if ($exe) {
        // Sau khi lưu, quay lại danh sách
        nv_redirect_location(NV_BASE_ADMINURL . 'index.php?' 
            . NV_LANG_VARIABLE . '=' . NV_LANG_DATA 
            . '&' . NV_NAME_VARIABLE . '=' . $module_name);
    }
}

// ============================
// HIỂN THỊ FORM GIAO DIỆN
// ============================
$xtpl = new XTemplate('add.tpl', NV_ROOTDIR . '/themes/' . $global_config['module_theme'] . '/modules/' . $module_file);
$xtpl->assign('LANG', $lang_module);
$xtpl->assign('GLANG', $lang_global);

// Gán danh sách khoa cho select
foreach ($list_khoa as $khoa) {
    $xtpl->assign('KHOA', $khoa);
    $xtpl->parse('main.khoa_loop');
}

$xtpl->parse('main');
$contents = $xtpl->text('main');

// Giao diện quản trị NukeViet
include NV_ROOTDIR . '/includes/header.php';
echo nv_admin_theme($contents);
include NV_ROOTDIR . '/includes/footer.php';
