<!-- BEGIN: main -->
<div class="table-responsive">
    <table class="table table-striped table-bordered table-hover">
        <colgroup>
            <col class="w100">
            <col span="1">
            <col span="2" class="w150">
        </colgroup>
        <thead>
            <tr>
                <th class="text-nowrap text-center">STT</th>
                <th class="text-nowrap text-center">Họ và Tên</th>
                <th class="text-nowrap text-center">Khoa</th>
                <th class="text-nowrap text-center">SĐT</th>
                <th class="text-nowrap text-center" colspan="2">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop -->
            <tr class="text-center">
                <td class="text-nowrap">{DATA.stt}</td>
                <td class="text-nowrap">{DATA.name}</td>
                <td class="text-nowrap">{DATA.khoa}</td>
                <td class="text-nowrap">{DATA.sdt}</td>
                <td class="text-nowrap">
                    <a href="{DATA.url_edit}" class="btn btn-primary btn-sm">
                        <i class="fa fa-edit"></i> Sửa
                    </a>
                </td>
                <td class="text-nowrap">
                    <a href="{DATA.url_delete}" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xóa không?');">
                        <i class="fa fa-trash"></i> Xóa
                    </a>
                </td>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>
<!-- END: main -->
