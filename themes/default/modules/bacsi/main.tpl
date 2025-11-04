<!-- BEGIN: main -->
<div class="table-responsive">
    <table class="table table-striped table-bordered table-hover">
        <colgroup>
            <col class="w100">
            <col span="1">
            <col span="2" class="w150">
        </colgroup>
        <thead>
            <tr class="text-center">
                <td class="text-nowrap">STT</td>
                <td class="text-nowrap">Họ và Tên</td>
                <td class="text-nowrap">Khoa</td>
                <td class="text-nowrap">SĐT</td>
                <td class="text-nowrap"></td>
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop    -->
            <tr class="text-center">
                <td class="text-nowrap">{DATA.id}</td>
                <td class="text-nowrap">{DATA.name}</td>
                <td class="text-nowrap">{DATA.khoa}</td>
                <td class="text-nowrap">{DATA.sdt}</td>
                <td class="text-nowrap">
                    <a href="{DATA.url_edit}" class="btn btn-default btn-sm"><i class="fa fa-edit"></i> {GLANG.edit}</a>
                </td>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>
<!-- END: main -->

