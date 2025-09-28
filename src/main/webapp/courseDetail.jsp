<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta content="width=device-width, initial-scale=1.0" name="viewport">
  <title>CourseDetail</title>
  <meta name="description" content="">
  <meta name="keywords" content="">

  <c:import url="layout/head.jsp"/>
</head>

<body class="portfolio-details-page">

  <c:import url="layout/header_nav.jsp"/>

  <main class="main">

    <!-- Page Title -->
    <div class="page-title dark-background" data-aos="fade" style="background-image: url(assets/img/page-title-bg.webp);">
      <div class="container position-relative">
        <h1>Courses Details</h1>
        <p>Our Key Object is to deliver the valuable price.</p>
      </div>
    </div><!-- End Page Title -->

    <!-- Course Details Section -->
    <section id="portfolio-details" class="portfolio-details section">

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="row gy-4 ">

			<div class="col-lg-8">
	          <div class="d-flex justify-content-center"  data-aos="fade-up" data-aos-delay="100">
	            
	            <img src="${course.imagePath }" class="img-fluid rounded-4 mb-4" style="width:100%; height:500px; object-fit:contain; background:#000;" alt="">
	          </div>
         	</div>
          <div class="col-lg-4">
            <div class="portfolio-info" data-aos="fade-up" data-aos-delay="200">
            <div class="w-100">
		      <div class="my-1"><h3>Title : <span>${course.title}</span></h3></div>
		    <div class="my-1"><h3>Price : <span>${course.price}</span></h3></div>
		    <div class="my-1"><h3>Description : <span>${course.description}</span></h3></div>
		    <form action="buy_controller" method="post">
		    <input type="hidden" name="course_id" value="${course.course_id}"/>
		    <button class="w-100 btn btn-outline-warning">Buy Now!</button>
		    </form>
		    
		    </div>
          </div>

        </div>

      </div>

    </section><!-- /Course Details Section -->


    </main>

<c:import url="layout/footer.jsp"/>

  <!-- Scroll Top -->
  <a href="#" id="scroll-top" class="scroll-top d-flex align-items-center justify-content-center"><i class="bi bi-arrow-up-short"></i></a>

  <!-- Preloader -->
  <div id="preloader"></div>

  <c:import url="layout/script.jsp" />
  

</body>

</html>