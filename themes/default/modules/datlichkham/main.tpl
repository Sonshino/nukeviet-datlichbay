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
                <td class="text-nowrap">Họ và tên bệnh nhân</td>
                <td class="text-nowrap">Bệnh</td>
                <td class="text-nowrap">Bác sĩ</td>
                <td class="text-nowrap">Date</td>
                <td class="text-nowrap">SDT bệnh nhân</td>

                
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop -->
            <tr class="text-center">
                <td class="text-nowrap">{DATA.id}</td>
                <td class="text-nowrap">{DATA.namebn}</td>
                <td class="text-nowrap">{DATA.disease}</td>
                <td class="text-nowrap">{DATA.name}</td>
                <td class="text-nowrap">{DATA.date}</td>
                <td class="text-nowrap">{DATA.sdtbn}</td>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>
<!-- END: main -->
