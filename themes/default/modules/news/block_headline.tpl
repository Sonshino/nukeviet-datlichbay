<!-- BEGIN: main -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link type="text/css" rel="stylesheet" href="{NV_BASE_SITEURL}themes/{TEMPLATE}/css/jquery.ui.tabs.css" />
<link type="text/css" rel="stylesheet" href="{NV_BASE_SITEURL}themes/{TEMPLATE}/css/contentslider.css" />

<style>
/* ==== Giao diện kiểu NEHS ==== */
#topnews {
	background: #ffffff;
	border-radius: 12px;
	box-shadow: 0 2px 10px rgba(0,0,0,0.08);
	padding: 20px;
	margin-bottom: 25px;
}

#topnews h3 {
	font-size: 18px;
	font-weight: 600;
	margin-top: 10px;
	color: #004aad;
	text-align: center;
}

#topnews h3 a {
	text-decoration: none;
	color: inherit;
}

#topnews h3 a:hover {
	color: #00357a;
}

/* --- Slider --- */
#slider1 {
	position: relative;
	overflow: hidden;
	border-radius: 12px;
}

#slider1 img {
	border-radius: 12px;
	width: 100%;
	height: auto;
	object-fit: cover;
}

.slider-pagination {
	text-align: center;
	margin-top: 12px;
}

.slider-pagination span {
	display: inline-block;
	width: 10px;
	height: 10px;
	border-radius: 50%;
	background: #ccc;
	margin: 0 4px;
	cursor: pointer;
	transition: all 0.3s ease;
}

.slider-pagination span.active {
	background: #004aad;
}

/* --- Tabs --- */
.tabs ul {
	display: flex;
	flex-wrap: wrap;
	border-bottom: 2px solid #e0e0e0;
	margin-top: 20px;
	padding-left: 0;
	list-style: none;
}

.tabs ul li {
	margin-right: 15px;
}

.tabs ul li a {
	display: block;
	padding: 8px 16px;
	color: #004aad;
	font-weight: 500;
	text-decoration: none;
	border-radius: 6px 6px 0 0;
	transition: all 0.3s ease;
}

.tabs ul li a:hover,
.tabs ul li.ui-tabs-active a {
	background: #004aad;
	color: #fff;
}

/* --- Danh sách tin --- */
.lastest-news {
	margin: 15px 0 0;
	padding: 0;
	list-style: none;
}

.lastest-news li {
	padding: 8px 0;
	border-bottom: 1px solid #f0f0f0;
}

.lastest-news li a {
	text-decoration: none;
	color: #333;
	font-weight: 500;
	transition: all 0.3s ease;
}

.lastest-news li a:hover {
	color: #004aad;
}

/* --- Tooltip --- */
.tooltip-inner {
	max-width: 300px;
	background: #ffffff;
	color: #333;
	box-shadow: 0 2px 10px rgba(0,0,0,0.15);
	border-radius: 8px;
	padding: 10px;
	text-align: left;
}
.tooltip-inner img {
	border-radius: 6px;
	margin-right: 8px;
}
.tooltip.bs-tooltip-top .tooltip-arrow::before {
	border-top-color: #ffffff;
}
</style>

<div id="topnews" class="panel panel-default clearfix">
	<div class="row">
		<!-- BEGIN: hots_news_img -->
		<div class="col-md-12">
			<div id="slider1" class="sliderwrapper">
				<!-- BEGIN: loop -->
				<div class="contentdiv clearfix">
					<a title="{HOTSNEWS.title}" href="{HOTSNEWS.link}" {HOTSNEWS.target_blank}>
						<img class="img-responsive" id="slImg{HOTSNEWS.imgID}" src="{PIX_IMG}" alt="{HOTSNEWS.image_alt}" />
					</a>
					<h3>
						<a title="{HOTSNEWS.title}" href="{HOTSNEWS.link}" {HOTSNEWS.target_blank}>
							{HOTSNEWS.title}
						</a>
					</h3>
				</div>
				<!-- END: loop -->
			</div>
			<div id="paginate-slider1" class="slider-pagination">&nbsp;</div>
		</div>
		<!-- END: hots_news_img -->

		<div class="col-md-12">
			<div id="tabs" class="tabs">
				<ul class="clearfix list-none list-items">
					<!-- BEGIN: loop_tabs_title -->
					<li>
						<a href="#tabs-{TAB_TITLE.id}">
							<span><span>{TAB_TITLE.title}</span></span>
						</a>
					</li>
					<!-- END: loop_tabs_title -->
				</ul>

				<!-- BEGIN: loop_tabs_content -->
				<div id="tabs-{TAB_TITLE.id}">
					<!-- BEGIN: content -->
					<ul class="lastest-news list-none list-items">
						<!-- BEGIN: loop -->
						<li>
							<a {TITLE} class="show" href="{LASTEST.link}" {LASTEST.target_blank}
							   data-content="{LASTEST.hometext_clean}"
							   data-img="{LASTEST.homeimgfile}"
							   data-rel="block_headline_tooltip">
							   {LASTEST.title}
							</a>
						</li>
						<!-- END: loop -->
					</ul>
					<!-- END: content -->
				</div>
				<!-- END: loop_tabs_content -->
			</div>
		</div>
	</div>
</div>

<!-- BEGIN: tooltip -->
<script type="text/javascript">
$(document).ready(function() {
	$("[data-rel='block_headline_tooltip'][data-content!='']").tooltip({
		placement: "{TOOLTIP_POSITION}",
		html: true,
		title: function() {
			return ( $(this).data('img') == ''
				? ''
				: '<img class="img-thumbnail pull-left margin_image" src="' + $(this).data('img') + '" width="90" />'
			  ) + '<p class="text-justify">' + $(this).data('content') + '</p><div class="clearfix"></div>';
		}
	});
});
</script>
<!-- END: tooltip -->
<!-- END: main -->
