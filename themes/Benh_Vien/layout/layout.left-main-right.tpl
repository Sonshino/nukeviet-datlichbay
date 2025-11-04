<!-- BEGIN: main -->
{FILE "header_only.tpl"}
{FILE "header_extended.tpl"}

<!-- BANNER SLIDER -->
<section class="banner-slider">
  <div class="slides">
    <div class="slide active">
      <img src="{NV_BASE_SITEURL}uploads/banner_hospital_1.jpg" alt="Banner bệnh viện 1">
    </div>
    <div class="slide">
      <img src="{NV_BASE_SITEURL}uploads/banner_hospital_2.jpg" alt="Banner bệnh viện 2">
    </div>
    <div class="slide">
      <img src="{NV_BASE_SITEURL}uploads/banner_hospital_3.jpg" alt="Banner bệnh viện 3">
    </div>
  </div>
  <button class="prev">&#10094;</button>
  <button class="next">&#10095;</button>
</section>

<!-- SECTION: DỊCH VỤ -->
<section class="service-section">
  <div class="service-box" onclick="window.location.href='http://localhost/nukeviet/vi/bacsi/datlichkhambacsi/'" style="cursor:pointer;">
    <img src="{NV_BASE_SITEURL}uploads/icon-calendar.png" alt="">
    <h3>Đặt lịch khám</h3>
    <p>Đặt lịch nhanh chóng với bác sĩ chuyên khoa.</p>
  </div>

  <div class="service-box" onclick="window.location.href='http://localhost/nukeviet/vi/bacsi/'" style="cursor:pointer;">
    <img src="{NV_BASE_SITEURL}uploads/icon-doctor.png" alt="">
    <h3>Đội ngũ bác sĩ</h3>
    <p>Bác sĩ giỏi, tận tâm, nhiều năm kinh nghiệm.</p>
  </div>

  <div class="service-box">
    <img src="{NV_BASE_SITEURL}uploads/icon-news.png" alt="">
    <h3>Tin tức & Sự kiện</h3>
    <p>Cập nhật thông tin mới nhất về sức khỏe.</p>
  </div>
</section>


<!-- NỘI DUNG MODULE -->
<main class="content-main">
  {MODULE_CONTENT}
</main>

<!-- FOOTER -->
<footer class="footer">
  © 2025 Bệnh viện của Kiên. Mọi quyền được bảo lưu.
</footer>

{FILE "footer_extended.tpl"}
{FILE "footer_only.tpl"}

<!-- STYLE -->
<style>
/* ===== SLIDER ===== */
.banner-slider {
  position: relative;
  width: 100%;
  overflow: hidden;
}
.slides {
  position: relative;
  height: 450px; /* giữ chiều cao container */
}
.slide {
  position: absolute;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  opacity: 0;
  transition: opacity 1s ease-in-out;
}
.slide.active {
  opacity: 1;
  z-index: 2;
}
.banner-slider img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}
.banner-slider button {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background-color: rgba(0,0,0,0.3);
  color: white;
  border: none;
  padding: 10px 18px;
  cursor: pointer;
  border-radius: 50%;
  font-size: 22px;
  transition: 0.3s;
  z-index: 5;
}
.banner-slider button:hover {
  background-color: rgba(0,0,0,0.6);
}
.prev { left: 20px; }
.next { right: 20px; }

/* ===== SERVICE SECTION ===== */
.service-section {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 25px;
  max-width: 1200px;
  margin: 50px auto;
}
.service-box {
  background: #f1f9ff;
  padding: 25px;
  border-radius: 12px;
  text-align: center;
  box-shadow: 0 2px 6px rgba(0,0,0,0.1);
  transition: transform 0.3s;
}
.service-box:hover {
  transform: translateY(-5px);
}
.service-box img {
  height: 60px;
  margin-bottom: 15px;
}

/* ===== CONTENT & FOOTER ===== */
.content-main {
  padding: 40px;
  max-width: 1200px;
  margin: auto;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}
.footer {
  background: #0078d4;
  color: white;
  text-align: center;
  padding: 15px 0;
  margin-top: 40px;
}
</style>

<!-- SCRIPT -->
<script>
document.addEventListener('DOMContentLoaded', function() {
  let currentSlide = 0;
  const slides = document.querySelectorAll('.slide');
  const prevBtn = document.querySelector('.prev');
  const nextBtn = document.querySelector('.next');

  function showSlide(index) {
    slides.forEach((slide, i) => {
      slide.classList.toggle('active', i === index);
    });
  }

  function changeSlide(n) {
    currentSlide = (currentSlide + n + slides.length) % slides.length;
    showSlide(currentSlide);
  }

  if(prevBtn) prevBtn.addEventListener('click', () => changeSlide(-1));
  if(nextBtn) nextBtn.addEventListener('click', () => changeSlide(1));

  setInterval(() => changeSlide(1), 5000);

  showSlide(currentSlide);
});
</script>
<!-- END: main -->

