<!-- BEGIN: main -->
<div class="table-responsive">
    <form class="navbar-form" method="post" action="">
        <input type="hidden" name="id" value="{DATA.id}">

        <table class="table table-borderless">
            <tr>
                <td><strong>Nhập họ và tên bệnh nhân</strong><sup class="required">(*)</sup></td>
                <td><input type="text" name="namebn" class="w300 form-control" value="{DATA.namebn}" required></td>
            </tr>

            <tr>
                <td><strong>Chọn khoa</strong><sup class="required">(*)</sup></td>
                <td>
                    <select name="disease" id="khoa" class="form-control w300" required>
                        <option value="">-- Chọn khoa --</option>
                        <!-- BEGIN: khoa_loop -->
                        <option value="{KHOA}">{KHOA}</option>
                        <!-- END: khoa_loop -->
                    </select>
                </td>
            </tr>

            <tr>
                <td><strong>Chọn bác sĩ</strong><sup class="required">(*)</sup></td>
                <td>
                    <select name="name" id="bacsi" class="form-control w300" required>
                        <option value="">-- Chọn bác sĩ --</option>
                    </select>
                </td>
            </tr>

            <tr>
                <td><strong>Ngày hẹn</strong><sup class="required">(*)</sup></td>
                <td><input type="date" name="date" class="w300 form-control" value="{DATA.date}" required></td>
            </tr>

            <tr>
                <td><strong>SĐT bệnh nhân</strong><sup class="required">(*)</sup></td>
                <td><input type="text" name="sdtbn" class="w300 form-control" value="{DATA.sdtbn}" required></td>
            </tr>

            <tr>
                <td colspan="3" class="text-center">
                    <input name="submit1" type="submit" value="{LANG.save}" class="btn btn-primary w100">
                </td>
            </tr>
        </table>
    </form>
</div>

<script>
document.getElementById('khoa').addEventListener('change', function() {
    var khoa = this.value;
    var bacsiSelect = document.getElementById('bacsi');
    bacsiSelect.innerHTML = '<option value="">-- Đang tải... --</option>';

    if (khoa) {
        fetch('index.php?' + nv_lang_variable + '=' + nv_lang_data + '&' 
            + nv_name_variable + '=datlichkham&op=add&ajax_khoa=' + encodeURIComponent(khoa))

            .then(response => response.json())
            .then(data => {
                bacsiSelect.innerHTML = '<option value="">-- Chọn bác sĩ --</option>';
                data.forEach(name => {
                    var opt = document.createElement('option');
                    opt.value = name;
                    opt.textContent = name;
                    bacsiSelect.appendChild(opt);
                });
            })
            .catch(() => {
                bacsiSelect.innerHTML = '<option value="">-- Lỗi tải dữ liệu --</option>';
            });
    } else {
        bacsiSelect.innerHTML = '<option value="">-- Chọn bác sĩ --</option>';
    }
});
</script>
<!-- END: main -->
