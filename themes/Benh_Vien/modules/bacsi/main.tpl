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
                <th class="text-nowrap">STT</th>
                <th class="text-nowrap">Họ và Tên</th>
                <th class="text-nowrap">Khoa</th>
                <th class="text-nowrap">SĐT</th>
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop -->
            <tr class="text-center">
                <td class="text-nowrap">{DATA.id}</td>
                <td class="text-nowrap">{DATA.name}</td>
                <td class="text-nowrap">{DATA.khoa}</td>
                <td class="text-nowrap">{DATA.sdt}</td>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>

<div class="text-center mt-4">
    <a class="btn btn-primary btn-lg"
       href="{NV_BASE_SITEURL}index.php?{NV_LANG_VARIABLE}={NV_LANG_DATA}&{NV_NAME_VARIABLE}=bacsi&{NV_OP_VARIABLE}=datlichkhambacsi">
       <i class="fa fa-calendar-check-o"></i> Đặt lịch khám ngay
    </a>
</div>
<!-- END: main -->
