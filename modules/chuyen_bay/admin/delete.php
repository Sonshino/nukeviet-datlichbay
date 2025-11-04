<?php

if (!defined('NV_IS_FILE_ADMIN')) {
    exit('Stop!!!');
}

$id = $nv_Request->get_int('id', 'get', 0);

if ($id > 0) {
    $sql = "DELETE FROM " . NV_PREFIXLANG . "_bacsi WHERE id = " . $id;
    if ($db->query($sql)) {
        // Sau khi xóa xong thì quay lại trang danh sách
        Header('Location: ' . NV_BASE_ADMINURL . 'index.php?' . NV_LANG_VARIABLE . '=' . NV_LANG_DATA .
            '&' . NV_NAME_VARIABLE . '=' . $module_name . '&' . NV_OP_VARIABLE . '=main');
        exit();
    } else {
        die('Không thể xóa bản ghi.');
    }
} else {
    die('ID không hợp lệ.');
}
