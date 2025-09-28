<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!-- 12 of Courses Section -->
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
				
				<c:forEach var="c" items="${courses}">
				<div
					class="col-lg-4 col-md-6 portfolio-item isotope-item filter-app">
					<div class="portfolio-content h-100">
						<img src="assets/img/portfolio/app-1.jpg" class="img-fluid" alt="">
						<div class="portfolio-info">
							<h4>${c.title}</h4>
							<p>${c.description}</p>
							<a href="assets/img/portfolio/app-1.jpg" title="App 1"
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

</section>
<!-- /12 of Coursers Section -->
