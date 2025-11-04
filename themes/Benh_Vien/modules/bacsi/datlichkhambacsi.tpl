<!-- BEGIN: main -->
<script>
var nv_lang_variable = '{NV_LANG_VARIABLE}';
var nv_lang_data     = '{NV_LANG_DATA}';
var nv_name_variable = '{NV_NAME_VARIABLE}';
var nv_op_variable   = '{NV_OP_VARIABLE}';
</script>

<div class="container" style="max-width:600px;margin:50px auto;">
    <!-- Lỗi/Thông báo -->
    <!-- BEGIN: error -->
    <div class="alert alert-danger">{ERROR}</div>
    <!-- END: error -->
    <!-- BEGIN: success -->
    <div class="alert alert-success">{SUCCESS}</div>
    <!-- END: success -->

    <form method="post">
        <div class="mb-3">
            <label>Họ và tên bệnh nhân</label>
            <input type="text" name="namebn" class="form-control" value="{DATA.namebn}" required>
        </div>

        <div class="mb-3">
            <label>Khoa</label>
            <select name="disease" id="khoa" class="form-control" required>
                <option value="">-- Chọn khoa --</option>
                <!-- BEGIN: khoa_loop -->
                <option value="{KHOA}" {DATA.disease:selected({KHOA})}>{KHOA}</option>
                <!-- END: khoa_loop -->
            </select>
        </div>

        <div class="mb-3">
            <label>Bác sĩ</label>
            <select name="name" id="bacsi" class="form-control" required>
                <option value="">-- Chọn bác sĩ --</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Ngày hẹn</label>
            <input type="date" name="date" class="form-control" value="{DATA.date}" required>
        </div>

        <div class="mb-3">
            <label>SĐT bệnh nhân</label>
            <input type="text" name="sdtbn" class="form-control" value="{DATA.sdtbn}" required>
        </div>

        <button type="submit" name="submit1" class="btn btn-primary w-100">Đặt lịch</button>
    </form>
</div>

<script>
document.getElementById('khoa').addEventListener('change', function() {
    var khoa = this.value;
    var bacsiSelect = document.getElementById('bacsi');
    bacsiSelect.innerHTML = '<option value="">-- Đang tải... --</option>';

    if (!khoa) {
        bacsiSelect.innerHTML = '<option value="">-- Chọn bác sĩ --</option>';
        return;
    }

    fetch('{NV_BASE_SITEURL}index.php?'+nv_lang_variable+'='+nv_lang_data+'&'+nv_name_variable+'=bacsi&'+nv_op_variable+'=datlichkhambacsi&ajax_khoa='+encodeURIComponent(khoa))
        .then(res => res.json())
        .then(data => {
            bacsiSelect.innerHTML = '<option value="">-- Chọn bác sĩ --</option>';
            data.forEach(function(name){
                var opt = document.createElement('option');
                opt.value = name;
                opt.textContent = name;
                bacsiSelect.appendChild(opt);
            });
        })
        .catch(()=>{ bacsiSelect.innerHTML = '<option value="">-- Lỗi tải dữ liệu --</option>'; });
});
</script>
<!-- END: main -->
