<!-- BEGIN: main -->
<div class="table-responsive">
    <form class="navbar-form" method="post" action="">
        <!-- Dòng ẩn để lưu ID khi sửa -->
        <input type="hidden" name="id" value="{DATA.id}">

        <table class="table table-borderless">
            <tr>
                <td><strong>Họ và tên</strong><sup class="required">(*)</sup></td>
                <td><input type="text" name="name" id="title" class="w300 form-control" value="{DATA.name}" required></td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td><strong>Khoa</strong><sup class="required">(*)</sup></td>
                <td><input type="text" name="khoa" class="w300 form-control" value="{DATA.khoa}" required></td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td><strong>SĐT</strong><sup class="required">(*)</sup></td>
                <td><input type="text" name="SDT" class="w300 form-control" value="{DATA.SDT}" required></td>
                <td>&nbsp;</td>
            </tr>

            <tr>
                <td colspan="3" class="text-center">
                    <input name="submit1" type="submit" value="{LANG.save}" class="btn btn-primary w100">
                </td>
            </tr>
        </table>
    </form>
</div>
<!-- END: main -->
