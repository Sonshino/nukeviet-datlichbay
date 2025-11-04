<!-- BEGIN: main -->
<style>
/* ==== HOT NEWS MODERN STYLE ==== */
#hot-news {
	margin-bottom: 25px;
}
#hot-news .panel {
	border: none;
	box-shadow: 0 3px 10px rgba(0,0,0,0.05);
	border-radius: 10px;
}
#hot-news .panel-body {
	padding: 20px;
}

/* Tin nổi bật chính */
#hot-news .main-news img {
	width: 100%;
	height: auto;
	border-radius: 10px;
	margin-bottom: 12px;
	transition: transform 0.3s ease;
}
#hot-news .main-news img:hover {
	transform: scale(1.02);
}
#hot-news .main-news h2 {
	font-size: 20px;
	font-weight: 700;
	color: #004aad;
	margin-bottom: 8px;
}
#hot-news .main-news p {
	font-size: 14px;
	color: #333;
	line-height: 1.6em;
}
#hot-news .main-news a.more {
	color: #004aad;
	font-weight: 600;
	text-decoration: none;
}
#hot-news .main-news a.more:hover {
	text-decoration: underline;
}

/* Các tin khác */
.hot-news-others ul {
	padding-left: 0;
	margin: 0;
	list-style: none;
}
.hot-news-others li {
	display: flex;
	align-items: center;
	padding: 8px 0;
	border-bottom: 1px dashed #ddd;
}
.hot-news-others li:last-child {
	border-bottom: none;
}
.hot-news-others img {
	width: 65px;
	height: 50px;
	object-fit: cover;
	border-radius: 6px;
	margin-left: 10px;
	transition: transform 0.3s ease;
}
.hot-news-others img:hover {
	transform: scale(1.05);
}
.hot-news-others a {
	color: #222;
	font-size: 15px;
	font-weight: 500;
	text-decoration: none;
	line-height: 1.4em;
	flex: 1;
}
.hot-news-others a:hover {
	color: #004aad;
}

/* Tooltip tùy chỉnh */
.tooltip-inner {
	max-width: 250px;
	text-align: left;
}
.tooltip-inner img {
	width: 80px;
	height: 60px;
	object-fit: cover;
	margin-right: 8px;
	border-radius: 4px;
}
</style>

<div id="hot-news">
	<div class="panel panel-default news_column">
		<div class="panel-body">
			<div class="row">
				<!-- Tin nổi bật chính -->
				<div class="col-md-7 col-sm-12 main-news">
					<a href="{main.link}" title="{main.title}" {main.target_blank}>
						<img src="{main.imgsource}" alt="{main.title}" />
					</a>
					<h2><a href="{main.link}" title="{main.title}" {main.target_blank}>{main.titleclean60}</a></h2>
					<p>{main.hometext}</p>
					<p class="text-right">
						<a href="{main.link}" class="more"><em class="fa fa-sign-out"></em> {lang.more}</a>
					</p>
				</div>

				<!-- Danh sách tin khác -->
				<div class="col-md-5 col-sm-12 hot-news-others">
					<ul>
						<!-- BEGIN: othernews -->
						<li>
							<a class="show black clearfix" href="{othernews.link}" {othernews.target_blank}
								<!-- BEGIN: tooltip -->
								data-placement="{TOOLTIP_POSITION}" data-content="{othernews.hometext_clean}"
								data-img="{othernews.imgsource}" data-rel="tooltip"
								<!-- END: tooltip -->
								title="{othernews.title}">
								<span>{othernews.titleclean60}</span>
								<img src="{othernews.imgsource}" alt="{othernews.title}" />
							</a>
						</li>
						<!-- END: othernews -->
					</ul>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- Tooltip script -->
<script type="text/javascript">
$(document).ready(function() {
	$("[data-rel='tooltip'][data-content!='']").tooltip({
		html: true,
		title: function() {
			return (
				($(this).data('img') == '' ? '' :
					'<img src="' + $(this).data('img') + '" style="float:left;margin-right:6px;width:70px;height:50px;border-radius:4px;">'
				) +
				'<div style="font-size:13px;line-height:1.4em;">' + $(this).data('content') + '</div><div class="clearfix"></div>'
			);
		}
	});
});
</script>
<!-- END: main -->
