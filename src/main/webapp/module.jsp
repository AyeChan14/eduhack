<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Dashboard</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>
<body class="bg-light">

	<div class="container-fluid">
		<div class="row flex-nowrap">

			<!-- Sidebar  -->
			<c:import url="layout/student_sidebar.jsp" />



			<!-- Main Content -->
			<main class="col py-0 d-flex flex-column min-vh-100">

				<!-- Top Navbar -->
				<header class="navbar navbar-light bg-white border-bottom px-3">
					<div
						class="d-flex w-100 justify-content-between align-items-center">

						<!-- Mobile Menu Button -->
						<button class="btn btn-outline-primary d-md-none me-2"
							type="button" data-bs-toggle="offcanvas"
							data-bs-target="#mobileSidebar">
							<i class="bi bi-list"></i>
						</button>

						<!-- Search -->
						<form class="d-flex flex-grow-1 me-3">
							<input class="form-control me-2" type="search"
								placeholder="Search..." aria-label="Search">
							<button class="btn btn-outline-primary d-none d-sm-inline"
								type="submit">
								<i class="bi bi-search"></i>
							</button>
						</form>

						<!-- Profile -->
						<div class="d-flex align-items-center">
							<span class="me-2 fw-semibold d-none d-sm-inline">Student</span>
							<img src="https://i.pravatar.cc/40"
								class="rounded-circle border border-primary border-2"
								alt="profile">
						</div>
					</div>
				</header>
				
				<div class=" my-2">
				<h3>My Lectures</h3>
				</div>

				<div class="accordion" id="courseModules">
				    <c:forEach var="t" items="${topic}">
				        <!-- One accordion item per topic -->
				        <div class="accordion-item shadow-sm rounded mb-3">
				            <h2 class="accordion-header" id="heading_${t.topicId}">
				                <button class="accordion-button fw-bold" type="button"
				                        data-bs-toggle="collapse"
				                        data-bs-target="#collapse_${t.topicId}"
				                        aria-expanded="false"
				                        aria-controls="collapse_${t.topicId}">
				                    ${t.topicName}
				                </button>
				            </h2>
				            <div id="collapse_${t.topicId}" class="accordion-collapse collapse"
				                 data-bs-parent="#courseModules">
				                <div class="accordion-body bg-light">
				
				                    <!-- Loop files for this topic -->
				                    <c:forEach var="f" items="${topic_files}">
				                        <c:if test="${f.topic_id == t.topicId}">
				                            <!-- File item -->
				                            <div class="d-flex align-items-center bg-white p-3 rounded shadow-sm mb-2">
				                                <i class="bi bi-file-earmark-text fs-4 text-primary me-3"></i>
				                                <div class="flex-grow-1">
				                                    <a href="${pageContext.request.contextPath}/${fn:replace(f.file_path, ' ', '%20')}"
				                                       class="fw-semibold text-decoration-none" target="_blank">
				                                        ${f.file_name}
				                                    </a>
				                                    <div class="small text-muted">PDF Document</div>
				                                </div>
				                                <span class="badge bg-success px-3 py-2">✔ Done</span>
				                            </div>
				                        </c:if>
				                    </c:forEach>
				
				                    <!-- You can also add Quizzes/Pages like your static example here -->
				                    <!-- Example: -->
				                    <div class="d-flex align-items-center bg-white p-3 rounded shadow-sm mb-2">
				                        <i class="bi bi-check2-square fs-4 text-danger me-3"></i>
				                        <div class="flex-grow-1">
				                            <a href="#" class="fw-semibold text-decoration-none">Quiz – ${t.topicName}</a>
				                        </div>
				                        <span class="badge bg-success px-3 py-2">✔ Done</span>
				                    </div>
				
				                </div>
				            </div>
				        </div>
				    </c:forEach>
				</div>

			        
			
				<!-- Footer -->
				<footer
					class="bg-white border-top text-center py-3 small text-muted mt-auto">
					© 2025, AllReserved| <a href="#"
						class="text-decoration-none">Docs</a> · <a href="#"
						class="text-decoration-none">Support</a>
				</footer>
			</main>

		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
