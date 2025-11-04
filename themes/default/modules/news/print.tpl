<!-- BEGIN: main -->
<style type="text/css">
/* ===== RESET CƠ BẢN ===== */
body {
	font-family: "Helvetica Neue", Helvetica, Arial, sans-serif;
	background: #fff;
	color: #222;
	font-size: 15px;
	line-height: 1.6em;
	margin: 0;
	padding: 20px;
}

#hd_print {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
}

#hd_print h2 {
	font-size: 24px;
	font-weight: 700;
	color: #004aad;
	margin: 0;
}

#hd_print a {
	color: #004aad;
	text-decoration: none;
	font-size: 14px;
}

#hd_print a:hover {
	text-decoration: underline;
}

hr {
	border: 0;
	height: 1px;
	background: #e3e3e3;
	margin: 15px 0;
}

/* ===== NỘI DUNG CHÍNH ===== */
#content h1 {
	font-size: 26px;
	font-weight: 700;
	color: #004aad;
	margin-bottom: 10px;
}

ul.list-inline {
	list-style: none;
	padding: 0;
	margin: 0 0 10px 0;
}

ul.list-inline li {
	display: inline-block;
	margin-right: 15px;
	color: #555;
	font-size: 14px;
}

ul.list-inline li a {
	color: #004aad;
	text-decoration: none;
}

ul.list-inline li a:hover {
	text-decoration: underline;
}

/* ===== HÌNH ẢNH ===== */
.imghome {
	margin: 10px 0 15px 0;
	text-align: center;
}

.imghome img {
	max-width: 100%;
	height: auto;
	border: 1px solid #ddd;
	border-radius: 8px;
}

.imghome p em {
	font-size: 13px;
	color: #555;
	display: block;
	margin-top: 5px;
}

/* ===== BODY TEXT ===== */
#bodytext {
	margin-top: 15px;
	text-align: justify;
	color: #333;
}

/* ===== THÔNG TIN TÁC GIẢ ===== */
#author {
	margin-top: 20px;
	border-top: 1px solid #ddd;
	padding-top: 10px;
	font-size: 14px;
	color: #444;
}

#author strong {
	color: #004aad;
}

/* ===== BẢN QUYỀN ===== */
.copyright {
	margin-top: 15px;
	font-size: 13px;
	color: #666;
}

/* ===== CHÂN TRANG ===== */
#footer {
	margin-top: 30px;
	border-top: 2px solid #004aad;
	padding-top: 10px;
	font-size: 14px;
	color: #333;
}

#footer #url {
	margin-bottom: 5px;
}

#footer a {
	color: #004aad;
	text-decoration: none;
}

#footer a:hover {
	text-decoration: underline;
}

/* ===== NÚT IN/ĐÓNG (ẨN KHI IN) ===== */
@media print {
	body {
		padding: 0;
	}
	.hidden-print {
		display: none !important;
	}
	a[href]:after {
		content: "";
	}
}
</style>

<div id="print">
	<div id="hd_print">
		<h2 class="pull-left">{CONTENT.sitename}</h2>
		<p class="pull-right">
			<a title="{CONTENT.sitename}" href="{CONTENT.url}/">{CONTENT.url}</a>
		</p>
	</div>
	<div class="clear"></div>
	<hr />

	<div id="content">
		<h1>{CONTENT.title}</h1>

		<ul class="list-inline">
			<li>{CONTENT.time}</li>
			<li class="hidden-print txtrequired">
				<em class="fa fa-print">&nbsp;</em>
				<a title="{LANG.print}" href="javascript:;" onclick="window.print()">{LANG.print}</a>
			</li>
			<li class="hidden-print txtrequired">
				<em class="fa fa-power-off">&nbsp;</em>
				<a title="{LANG.print_close}" href="javascript:;" onclick="window.close()">{LANG.print_close}</a>
			</li>
		</ul>

		<!-- BEGIN: no_public -->
		<div class="alert alert-warning">
			{LANG.no_public}
		</div>
		<!-- END: no_public -->

		<div id="hometext">
			<!-- BEGIN: image -->
			<div class="imghome">
				<img alt="{CONTENT.image.alt}" src="{CONTENT.image.src}" width="{CONTENT.image.width}" class="img-thumbnail" />
				<!-- BEGIN: note -->
				<p><em>{CONTENT.image.note}</em></p>
				<!-- END: note -->
			</div>
			<!-- END: image -->
			{CONTENT.hometext}
		</div>

		<!-- BEGIN: imagefull -->
		<div class="imghome">
			<img alt="{CONTENT.image.alt}" src="{CONTENT.image.src}" width="{CONTENT.image.width}" class="img-thumbnail" />
			<!-- BEGIN: note -->
			<p><em>{CONTENT.image.note}</em></p>
			<!-- END: note -->
		</div>
		<!-- END: imagefull -->

		<div id="bodytext" class="clearfix">
			{CONTENT.bodytext}
		</div>

		<!-- BEGIN: author -->
		<div id="author">
			<!-- BEGIN: name -->
			<p><strong>{LANG.author}:</strong> {CONTENT.author}</p>
			<!-- END: name -->
			<!-- BEGIN: source -->
			<p><strong>{LANG.source}:</strong> {CONTENT.source}</p>
			<!-- END: source -->
		</div>
		<!-- END: author -->

		<!-- BEGIN: copyright -->
		<div class="copyright">{CONTENT.copyvalue}</div>
		<!-- END: copyright -->
	</div>

	<div id="footer" class="clearfix">
		<div id="url">
			<strong>{LANG.print_link}:</strong> {CONTENT.link}
		</div>
		<div class="copyright">&copy; {CONTENT.sitename}</div>
		<div id="contact">
			<a href="mailto:{CONTENT.contact}">{CONTENT.contact}</a>
		</div>
	</div>
</div>
<!-- END: main -->
