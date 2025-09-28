<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>Service Details - Dewi Bootstrap Template</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

<c:import url="layout/head.jsp"/>

</head>

<body class="service-details-page">

<c:import url="layout/header_nav.jsp" />
  
  <main class="main">

    <!-- Page Title -->
    <div class="page-title dark-background" data-aos="fade" style="background-image: url(assets/img/page-title-bg.webp);">
      <div class="container position-relative">
        <h1>Available Courses</h1>
        <p>Our purpose is to deliver the effective values.</p>
      </div>
    </div><!-- End Page Title -->

    <!-- Service Details Section -->
    <section id="courses" class="portfolio section">

	<!-- Section Title -->
	<div class="container section-title" data-aos="fade-up">
		<h2>Courses Details</h2>
		<p>CHECK OUR COURSES</p>
	</div>
	<!-- End Section Title -->

	<div class="container">

		<div class="isotope-layout" data-default-filter="*"
			data-layout="masonry" data-sort="original-order">

			<ul class="portfolio-filters isotope-filters" data-aos="fade-up"
				data-aos-delay="100">
				<li data-filter="*" class="filter-active">All</li>
				<li data-filter=".filter-app">App</li>
				<li data-filter=".filter-product">Product</li>
				<li data-filter=".filter-branding">Branding</li>
				<li data-filter=".filter-books">Books</li>
			</ul>
			<!-- End Portfolio Filters -->

			<div class="row gy-4 isotope-container" data-aos="fade-up"
				data-aos-delay="200">
				<c:if test="${empty courses}">
				    <p>No courses available</p>
				</c:if>
				<c:forEach var="c" items="${courses}">
				<div
					class="col-lg-4 col-md-6 portfolio-item isotope-item filter-app">
					<div class="portfolio-content h-100">
					
						<img src="${c.imagePath}" class="img-fluid" style="width:500px; height:200px; object-fit:contain; background:#000;" alt="">
						<div class="portfolio-info">
							<h4>${c.title}</h4>
							<p>${c.description}</p>
							<a href="assets/img/portfolio/app-1.jpg" title="${c.title}"
								data-gallery="portfolio-gallery-app"
								class="glightbox preview-link"><i class="bi bi-zoom-in"></i></a>
							<a href="courseDetail.jsp" title="More Details"
								class="details-link"><i class="bi bi-link-45deg"></i></a>
						</div>
					</div>
				</div>
				</c:forEach>

				
		</div>

	</div>

</section><!-- /Service Details Section -->

  </main>

<c:import url="layout/footer.jsp"/>
  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <c:import url="layout/script.jsp"/>

</body>

</html>