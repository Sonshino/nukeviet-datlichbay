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
                <th class="text-nowrap text-center">Tên bệnh nhân</th>
                <th class="text-nowrap text-center">Bệnh</th>
                <th class="text-nowrap text-center">Bác sĩ</th>
                <th class="text-nowrap text-center">Ngày khám</th>
                <th class="text-nowrap text-center">SDT bệnh nhân</th>
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop -->
            <tr>
                <td class="text-nowrap text-center">{DATA.id}</td>
                <td class="text-nowrap text-center">{DATA.namebn}</td>
                <td class="text-nowrap text-center">{DATA.disease}</td>
                <td class="text-nowrap text-center">{DATA.name}</td>
                <td class="text-nowrap text-center">{DATA.date}</td>
                <td class="text-nowrap text-center">{DATA.sdtbn}</td>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>
<!-- END: main -->
