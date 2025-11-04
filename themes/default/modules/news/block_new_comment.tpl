<!-- BEGIN: main -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* ==== Giao diện bình luận kiểu NEHS ==== */
.comment-list {
	padding: 0;
	margin: 0;
	list-style: none;
}

.comment-list .media {
	display: flex;
	align-items: flex-start;
	background: #ffffff;
	padding: 15px;
	border-radius: 10px;
	margin-bottom: 12px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
	transition: all 0.3s ease;
}

.comment-list .media:hover {
	transform: translateY(-2px);
	box-shadow: 0 3px 10px rgba(0,0,0,0.1);
}

/* Avatar */
.comment-list .avatar {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	background: #004aad;
	color: #fff;
	font-size: 22px;
	display: flex;
	align-items: center;
	justify-content: center;
	margin-right: 15px;
	flex-shrink: 0;
}

/* Thông tin */
.comment-info {
	font-size: 14px;
	color: #666;
	margin-bottom: 6px;
}

.comment-info strong {
	color: #004aad;
}

.comment-info a.cm_item {
	color: #2a6df5;
	text-decoration: none;
}

.comment-info a.cm_item:hover {
	text-decoration: underline;
}

/* Nội dung bình luận */
.comment-list p {
	font-size: 15px;
	color: #333;
	margin: 0;
	line-height: 1.5;
}

.comment-list p a {
	color: #333;
	text-decoration: none;
}

.comment-list p a:hover {
	color: #004aad;
}

/* Phân trang */
.text-center {
	margin-top: 20px;
}

.text-center a {
	display: inline-block;
	padding: 6px 12px;
	background: #004aad;
	color: #fff;
	border-radius: 6px;
	text-decoration: none;
	margin: 0 2px;
	font-size: 14px;
}

.text-center a:hover {
	background: #00357a;
}
</style>

<ul class="media-list comment-list">
	<!-- BEGIN: loop -->
	<li class="media">
		<!-- Avatar -->
		<div class="avatar">
			<em class="fa fa-user"></em>
		</div>

		<div class="media-body">
			<div class="comment-info">
				<em class="fa fa-user">&nbsp;</em>
				<strong class="cm_item">{COMMENT.post_name}</strong>
				
				<!-- BEGIN: emailcomm -->
				<em class="fa fa-envelope">&nbsp;</em>
				<a class="cm_item" title="mailto {COMMENT.post_email}" href="mailto:{COMMENT.post_email}">
					{COMMENT.post_email}
				</a>
				<!-- END: emailcomm -->

				<em class="fa fa-clock">&nbsp;</em>
				<span class="small">{LANG.pubtime} {COMMENT.post_time}</span>
			</div>

			<p>
				<a href="{COMMENT.url_comment}#idcomment">{COMMENT.content}</a>
			</p>
		</div>
	</li>
	<!-- END: loop -->
</ul>

<div class="text-center">
	{PAGE}
</div>
<!-- END: main -->
