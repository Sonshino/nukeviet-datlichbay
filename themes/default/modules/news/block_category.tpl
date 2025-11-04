<!-- BEGIN: subcat -->
<ul class="submenu">
	<!-- BEGIN: loop -->
	<li>
		<a href="{SUBCAT.link}" title="{SUBCAT.title}">
			<i class="fa fa-angle-right"></i> {SUBCAT.title0}
		</a>
		<!-- BEGIN: sub -->
		{SUB}
		<!-- END: sub -->
	</li>
	<!-- END: loop -->
</ul>
<!-- END: subcat -->

<!-- BEGIN: main -->
<link rel="stylesheet" type="text/css" href="{NV_BASE_SITEURL}themes/{TEMPLATE}/css/jquery.metisMenu.css" />
<script type="text/javascript" src="{NV_STATIC_URL}{NV_ASSETS_DIR}/js/jquery/jquery.metisMenu.js"></script>

<style>
/* --- Menu bác sĩ NEHS style --- */
.sidebar {
	background: #ffffff;
	border-radius: 8px;
	padding: 0;
	box-shadow: 0 2px 6px rgba(0,0,0,0.08);
}

.sidebar-nav ul {
	list-style: none;
	margin: 0;
	padding: 0;
}

.sidebar-nav ul li {
	border-bottom: 1px solid #eee;
}

.sidebar-nav ul li a {
	display: block;
	padding: 12px 18px;
	color: #004aad;
	font-weight: 500;
	text-decoration: none;
	transition: all 0.3s ease;
}

.sidebar-nav ul li a:hover {
	background: #e6f0ff;
	color: #002e73;
}

.sidebar-nav .submenu {
	background: #f9f9f9;
}

.sidebar-nav .submenu li a {
	padding-left: 32px;
	font-size: 14px;
	color: #333;
}

.sidebar-nav .submenu li a:hover {
	background: #dce8ff;
	color: #002e73;
}

.fa.arrow {
	float: right;
	font-size: 12px;
	color: #888;
	margin-top: 3px;
}
</style>

<div class="clearfix panel metismenu">
	<aside class="sidebar">
		<nav class="sidebar-nav">
			<ul id="menu_{MENUID}">
				<!-- BEGIN: cat -->
				<li>
					<a href="{CAT.link}" title="{CAT.title}">
						{CAT.title0}
						<!-- BEGIN: subcat -->
						<span class="fa arrow"></span>
						<!-- END: subcat -->
					</a>
					<!-- BEGIN: subcat -->
					{SUBCAT}
					<!-- END: subcat -->
				</li>
				<!-- END: cat -->
			</ul>
		</nav>
	</aside>
</div>

<script type="text/javascript">
$(function () {
	$('#menu_{MENUID}').metisMenu({
		toggle: true
	});
});
</script>
<!-- END: main -->
