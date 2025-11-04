<!-- BEGIN: main -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* --- Giao diện kiểu NEHS --- */
.content {
	display: flex;
	justify-content: center;
	align-items: center;
	gap: 20px;
	padding: 40px 0;
	background: #f8faff;
	border-radius: 12px;
	box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}

.content a {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 12px 20px;
	background: #004aad;
	color: #fff;
	font-weight: 500;
	text-decoration: none;
	border-radius: 8px;
	transition: all 0.3s ease;
	font-size: 15px;
}

.content a:hover {
	background: #00357a;
	transform: translateY(-2px);
}

.content a i {
	font-size: 16px;
}
</style>

<div class="content clearfix">
	<a title="{LANG.content}" href="{LINK_CONTENT}">
		<i class="fa fa-list"></i> {LANG.content}
	</a>

	<a title="{LANG.add_content}" href="{LINK_ADD_CONTENT}">
		<i class="fa fa-plus-circle"></i> {LANG.add_content}
	</a>
</div>
<!-- END: main -->
