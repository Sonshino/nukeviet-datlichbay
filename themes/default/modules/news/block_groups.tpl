<!-- BEGIN: main -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* --- Giao diện kiểu NEHS cho block_groups --- */
.block_groups {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
	gap: 20px;
	padding: 20px 10px;
	list-style: none;
	margin: 0;
}

.block_groups li {
	background: #ffffff;
	border-radius: 10px;
	box-shadow: 0 2px 8px rgba(0,0,0,0.08);
	padding: 15px;
	text-align: center;
	transition: all 0.3s ease;
}

.block_groups li:hover {
	transform: translateY(-4px);
	box-shadow: 0 4px 12px rgba(0,0,0,0.12);
}

.block_groups li img {
	width: 90px;
	height: 90px;
	border-radius: 50%;
	object-fit: cover;
	margin-bottom: 10px;
}

.block_groups li a.show {
	display: block;
	font-weight: 600;
	color: #004aad;
	font-size: 15px;
	text-decoration: none;
}

.block_groups li a.show:hover {
	color: #00357a;
}

.tooltip-inner img {
	margin-right: 8px;
	border-radius: 6px;
}
</style>

<ul class="block_groups">
    <!-- BEGIN: loop -->
    <li>
        <!-- BEGIN: img -->
        <a href="{ROW.link}" title="{ROW.title}" {ROW.target_blank}>
            <img src="{ROW.thumb}" alt="{ROW.title}" width="{ROW.blockwidth}" />
        </a>
        <!-- END: img -->
        <a {TITLE} class="show" href="{ROW.link}" {ROW.target_blank}
           data-content="{ROW.hometext_clean}"
           data-img="{ROW.thumb}"
           data-rel="block_tooltip">
           {ROW.title_clean}
        </a>
    </li>
    <!-- END: loop -->
</ul>

<!-- BEGIN: tooltip -->
<script type="text/javascript">
$(document).ready(function() {
    $("[data-rel='block_tooltip'][data-content!='']").tooltip({
        placement: "{TOOLTIP_POSITION}",
        html: true,
        title: function() {
            return ( $(this).data('img') == ''
                ? ''
                : '<img class=\"img-thumbnail pull-left margin_image\" src=\"' + $(this).data('img') + '\" width=\"90\" />'
              ) + '<p class=\"text-justify\">' + $(this).data('content') + '</p><div class=\"clearfix\"></div>';
        }
    });
});
</script>
<!-- END: tooltip -->
<!-- END: main -->
