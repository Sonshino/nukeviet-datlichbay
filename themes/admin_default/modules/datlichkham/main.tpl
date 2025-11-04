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
                <th class="text-nowrap">Tên bệnh nhân</th>
                <th class="text-nowrap">Bệnh</th>
                <th class="text-nowrap">bác sĩ</th>
                <th class="text-nowrap">date</th>
                <th class="text-nowrap">SDT bệnh nhân</th>
            </tr>
        </thead>
        <tbody>
            <!-- BEGIN: loop -->
            <tr class="text-center">
                <th class="text-nowrap">{DATA.id}</th>
                <th class="text-nowrap">{DATA.namebn}</th>
                <th class="text-nowrap">{DATA.disease}</th>
                <th class="text-nowrap">{DATA.name}</th>
                <th class="text-nowrap">{DATA.date}</th>
                <th class="text-nowrap">{DATA.sdtbn}</th>
            </tr>
            <!-- END: loop -->
        </tbody>
    </table>
</div>
<!-- END: main -->
