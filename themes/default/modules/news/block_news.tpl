<!-- BEGIN: main -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* ==== Giao diện block news hiện đại ==== */
.block_news {
	padding: 0;
	margin: 0;
	list-style: none;
}

.block_news li {
	display: flex;
	align-items: center;
	background: #fff;
	padding: 10px;
	border-radius: 10px;
	margin-bottom: 10px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
	transition: all 0.3s ease;
}

.block_news li:hover {
	transform: translateY(-2px);
	box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

/* Ảnh thumbnail */
.block_news img {
	width: 90px;
	height: 70px;
	object-fit: cover;
	border-radius: 8px;
	margin-right: 12px;
	transition: transform 0.3s ease;
}

.block_news li:hover img {
	transform: scale(1.05);
}

/* Tiêu đề */
.block_news a.show {
	color: #004aad;
	font-weight: 600;
	font-size: 15px;
	text-decoration: none;
	line-height: 1.4em;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.block_news a.show:hover {
	color: #002d80;
	text-decoration: underline;
}

/* Icon bài viết mới */
.icon_new {
	display: inline-block;
	background: #ff3b30;
	color: #fff;
	font-size: 10px;
	font-weight: bold;
	padding: 2px 5px;
	border-radius: 4px;
	margin-left: 6px;
}
</style>

<ul class="block_news list-none list-items">
	<!-- BEGIN: newloop -->
	<li class="clearfix">
		<!-- BEGIN: imgblock -->
		<a title="{blocknews.title}" href="{blocknews.link}" {blocknews.target_blank}>
			<img src="{blocknews.imgurl}" alt="{blocknews.title}" width="{blocknews.width}" class="img-thumbnail pull-left mr-1"/>
		</a>
		<!-- END: imgblock -->
		<a {TITLE} class="show" href="{blocknews.link}" {blocknews.target_blank}
			data-content="{blocknews.hometext_clean}"
			data-img="{blocknews.imgurl}"
			data-rel="block_news_tooltip">
			{blocknews.title}
			<!-- BEGIN: newday -->
			<span class="icon_new">NEW</span>
			<!-- END: newday -->
		</a>
	</li>
	<!-- END: newloop -->
</ul>

<!-- BEGIN: tooltip -->
<script type="text/javascript">
$(document).ready(function() {
	$("[data-rel='block_news_tooltip'][data-content!='']").tooltip({
		placement: "{TOOLTIP_POSITION}",
		html: true,
		title: function() {
			return (
				($(this).data('img') == '' ? '' :
					'<img class="img-thumbnail pull-left margin_image" src="' + $(this).data('img') + '" width="90" style="margin-right:8px;" />'
				) +
				'<p class="text-justify" style="margin:0; font-size:13px; color:#444;">' + $(this).data('content') + '</p><div class="clearfix"></div>'
			);
		}
	});
});
</script>
<!-- END: tooltip -->
<!-- END: main -->
