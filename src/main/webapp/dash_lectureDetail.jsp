<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<meta name="description" content="">
<meta name="author" content="">

<title>Instructor-Dashboard</title>

<c:import url="layout/head_dash.jsp" />


</head>

<body id="page-top">

	<!-- Page Wrapper -->
	<div id="wrapper">

		<!-- Sidebar -->
		<ul
			class="navbar-nav bg-gradient-primary sidebar sidebar-dark accordion"
			id="accordionSidebar">

			<!-- Sidebar - Brand -->
			<a
				class="sidebar-brand d-flex align-items-center justify-content-center"
				href="index.html">
				<div class="sidebar-brand-icon rotate-n-15">
					<i class="fas fa-laugh-wink"></i>
				</div>
				<div class="sidebar-brand-text mx-3">${user.getName()}</div>
			</a>

			<hr class="sidebar-divider my-0">

			<!-- Dashboard -->
			<li class="nav-item" id="dashItem"><a class="nav-link" href="#"
				onclick="loadPage(this, 'instructor_layout/dash_home.jsp', '')">
					<i class="fas fa-fw fa-tachometer-alt"></i> <span>Dashboard</span>
			</a></li>

			<hr class="sidebar-divider">
			<div class="sidebar-heading">My Lecture</div>

			<c:forEach var="c" items="${courses}">
				<li class="nav-item">
					<form method="post" action="instDashboard" class="nav-item">
						<!-- hidden inputs for course fields -->
						<input type="hidden" name="course_id" value="${c.course_id}">
						<input type="hidden" name="title" value="${c.title}">
						<!-- submit button styled like a link -->
						<button type="submit" class="btn btn-link nav-link p-2">
							<i class="fas fa-fw fa-chart-area"></i> <span>${c.title}</span>
						</button>
					</form>
				</li>
			</c:forEach>


		</ul>

		<!-- End of Sidebar -->

		<!-- Content Wrapper -->
		<div id="content-wrapper" class="d-flex flex-column">

			<!-- Main Content -->
			<div id="content">

				<!-- Topbar -->
				<nav
					class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top shadow">

					<!-- Sidebar Toggle (Topbar) -->
					<button id="sidebarToggleTop"
						class="btn btn-link d-md-none rounded-circle mr-3">
						<i class="fa fa-bars"></i>
					</button>

					<a href="index.jsp" class="btn btn-primary">Home</a>
					<!-- Topbar Navbar -->
					<ul class="navbar-nav ml-auto">

						<!-- Nav Item - Search Dropdown (Visible Only XS) -->
						<li class="nav-item dropdown no-arrow d-sm-none"><a
							class="nav-link dropdown-toggle" href="#" id="searchDropdown"
							role="button" data-toggle="dropdown" aria-haspopup="true"
							aria-expanded="false"> <i class="fas fa-search fa-fw"></i>
						</a> <!-- Dropdown - Messages -->
							<div
								class="dropdown-menu dropdown-menu-right p-3 shadow animated--grow-in"
								aria-labelledby="searchDropdown">
								<form class="form-inline mr-auto w-100 navbar-search">
									<div class="input-group">
										<input type="text"
											class="form-control bg-light border-0 small"
											placeholder="Search for..." aria-label="Search"
											aria-describedby="basic-addon2">
										<div class="input-group-append">
											<button class="btn btn-primary" type="button">
												<i class="fas fa-search fa-sm"></i>
											</button>
										</div>
									</div>
								</form>
							</div></li>

						<!-- Nav Item - Alerts -->
						<li class="nav-item dropdown no-arrow mx-1"><a
							class="nav-link dropdown-toggle" href="#" id="alertsDropdown"
							role="button" data-toggle="dropdown" aria-haspopup="true"
							aria-expanded="false"> <i class="fas fa-bell fa-fw"></i> <!-- Counter - Alerts -->
								<span class="badge badge-danger badge-counter">3+</span>
						</a> <!-- Dropdown - Alerts -->
							<div
								class="dropdown-list dropdown-menu dropdown-menu-right shadow animated--grow-in"
								aria-labelledby="alertsDropdown">
								<h6 class="dropdown-header">Alerts Center</h6>
								<a class="dropdown-item d-flex align-items-center" href="#">
									<div class="mr-3">
										<div class="icon-circle bg-primary">
											<i class="fas fa-file-alt text-white"></i>
										</div>
									</div>
									<div>
										<div class="small text-gray-500">December 12, 2019</div>
										<span class="font-weight-bold">A new monthly report is
											ready to download!</span>
									</div>
								</a> <a class="dropdown-item d-flex align-items-center" href="#">
									<div class="mr-3">
										<div class="icon-circle bg-success">
											<i class="fas fa-donate text-white"></i>
										</div>
									</div>
									<div>
										<div class="small text-gray-500">December 7, 2019</div>
										$290.29 has been deposited into your account!
									</div>
								</a> <a class="dropdown-item d-flex align-items-center" href="#">
									<div class="mr-3">
										<div class="icon-circle bg-warning">
											<i class="fas fa-exclamation-triangle text-white"></i>
										</div>
									</div>
									<div>
										<div class="small text-gray-500">December 2, 2019</div>
										Spending Alert: We've noticed unusually high spending for your
										account.
									</div>
								</a> <a class="dropdown-item text-center small text-gray-500"
									href="#">Show All Alerts</a>
							</div></li>

						<!-- Nav Item - Messages -->
						<li class="nav-item dropdown no-arrow mx-1"><a
							class="nav-link dropdown-toggle" href="#" id="messagesDropdown"
							role="button" data-toggle="dropdown" aria-haspopup="true"
							aria-expanded="false"> <i class="fas fa-envelope fa-fw"></i>
								<!-- Counter - Messages --> <span
								class="badge badge-danger badge-counter">7</span>
						</a> <!-- Dropdown - Messages -->
							<div
								class="dropdown-list dropdown-menu dropdown-menu-right shadow animated--grow-in"
								aria-labelledby="messagesDropdown">
								<h6 class="dropdown-header">Message Center</h6>
								<a class="dropdown-item d-flex align-items-center" href="#">
									<div class="dropdown-list-image mr-3">
										<img class="rounded-circle" src="img/undraw_profile_1.svg"
											alt="...">
										<div class="status-indicator bg-success"></div>
									</div>
									<div class="font-weight-bold">
										<div class="text-truncate">Hi there! I am wondering if
											you can help me with a problem I've been having.</div>
										<div class="small text-gray-500">Emily Fowler · 58m</div>
									</div>
								</a> <a class="dropdown-item d-flex align-items-center" href="#">
									<div class="dropdown-list-image mr-3">
										<img class="rounded-circle" src="img/undraw_profile_2.svg"
											alt="...">
										<div class="status-indicator"></div>
									</div>
									<div>
										<div class="text-truncate">I have the photos that you
											ordered last month, how would you like them sent to you?</div>
										<div class="small text-gray-500">Jae Chun · 1d</div>
									</div>
								</a> <a class="dropdown-item d-flex align-items-center" href="#">
									<div class="dropdown-list-image mr-3">
										<img class="rounded-circle" src="img/undraw_profile_3.svg"
											alt="...">
										<div class="status-indicator bg-warning"></div>
									</div>
									<div>
										<div class="text-truncate">Last month's report looks
											great, I am very happy with the progress so far, keep up the
											good work!</div>
										<div class="small text-gray-500">Morgan Alvarez · 2d</div>
									</div>
								</a> <a class="dropdown-item d-flex align-items-center" href="#">
									<div class="dropdown-list-image mr-3">
										<img class="rounded-circle"
											src="https://source.unsplash.com/Mv9hjnEUHR4/60x60" alt="...">
										<div class="status-indicator bg-success"></div>
									</div>
									<div>
										<div class="text-truncate">Am I a good boy? The reason I
											ask is because someone told me that people say this to all
											dogs, even if they aren't good...</div>
										<div class="small text-gray-500">Chicken the Dog · 2w</div>
									</div>
								</a> <a class="dropdown-item text-center small text-gray-500"
									href="#">Read More Messages</a>
							</div></li>

						<div class="topbar-divider d-none d-sm-block"></div>

						<!-- Nav Item - User Information -->
						<li class="nav-item dropdown no-arrow"><a
							class="nav-link dropdown-toggle" href="#" id="userDropdown"
							role="button" data-toggle="dropdown" aria-haspopup="true"
							aria-expanded="false"> <span
								class="mr-2 d-none d-lg-inline text-gray-600 small">${user.getName()}</span>
								<img class="img-profile rounded-circle"
								src="img/undraw_profile.svg">
						</a> <!-- Dropdown - User Information -->
							<div
								class="dropdown-menu dropdown-menu-right shadow animated--grow-in"
								aria-labelledby="userDropdown">
								<a class="dropdown-item" href="#"> <i
									class="fas fa-user fa-sm fa-fw mr-2 text-gray-400"></i> Profile
								</a> <a class="dropdown-item" href="#"> <i
									class="fas fa-cogs fa-sm fa-fw mr-2 text-gray-400"></i>
									Settings
								</a> <a class="dropdown-item" href="#"> <i
									class="fas fa-list fa-sm fa-fw mr-2 text-gray-400"></i>
									Activity Log
								</a>
								<div class="dropdown-divider"></div>
								<a class="dropdown-item" href="#" data-toggle="modal"
									data-target="#logoutModal"> <i
									class="fas fa-sign-out-alt fa-sm fa-fw mr-2 text-gray-400"></i>
									Logout
								</a>
							</div></li>

					</ul>

				</nav>
				<!-- End of Topbar -->

				<!-- Begin Page Content -->
				<div class="container-fluid">

					
					

					<button type="button" class="btn btn-primary"
						data-bs-toggle="modal" data-bs-target="#staticBackdrop">
						Add Lecture</button>


					<!-- Modal -->
					<div class="modal fade" id="staticBackdrop"
						data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1"
						aria-labelledby="staticBackdropLabel" aria-hidden="true">
						<div class="modal-dialog">
							<div class="modal-content">
								<div class="modal-header">
									<h5 class="modal-title" id="staticBackdropLabel">
										<h3><%=request.getParameter("title")%></h3>
									</h5>
									<button type="button" class="btn-close" data-bs-dismiss="modal"
										aria-label="Close"></button>
								</div>
								<div class="modal-body">
									<form action="topic_controller"
										method="post" enctype="multipart/form-data">
										<input type="hidden" name="mode" value="addTopic" /> <input
											type="hidden" name="id" value="${course_id}" />
										<div class="mb-3">
											<label for="topicName" class="form-label">Topic Name</label>
											<input type="text" class="form-control" id="topicName"
												name="topic_name" placeholder="Enter topic title" required>
										</div>

										<input type="hidden" name="courseId"
											value="${sessionScope.course_id}">

										<div class="mb-3">
											<label for="description" class="form-label">File
												Description</label>
											<textarea class="form-control" id="description"
												name="description" rows="3" required></textarea>
										</div>

										<div class="mb-3">
											<label for="fileUpload" class="form-label">Choose
												File</label> <input type="file" class="form-control" name="file"
												id="inputGroupFile02">
										</div>

										<div class="mb-3">
											<label for="fileType" class="form-label">File Type</label> <select
												class="form-select" id="fileType" name="file_type" required>
												<option value="">-- Select File Type --</option>
												<option value="pdf">PDF</option>
												<option value="docx">Word Document</option>
												<option value="pptx">PowerPoint</option>
												<option value="xlsx">Excel</option>
												<option value="zip">ZIP Archive</option>
												<option value="other">Other</option>
											</select>
										</div>

										<div class="d-grid">
											<button type="submit" class="btn btn-primary">Upload</button>
										</div>
									</form>

								</div>
								<!--  <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        <button type="button" class="btn btn-primary">Understood</button>
      </div> -->
							</div>
						</div>
					</div>
					<!-- Content Row -->
					<div class="row" id="mainContent">


						<div class="card shadow-sm col-md-12 my-5">
							<table class="table table-striped table-bordered align-middle">
								<thead class="table-dark">
									<tr>
										<th>No.</th>
										<th>Topic Name</th>
										<th>File Name</th>
										<th>Description</th>
										<th>File Type</th>
										<th>Download Count</th>
										<th>Uploaded At</th>
										<th>Action</th>
									</tr>
								</thead>
								<tbody>

									<%
									int count = 1;
									%>
									<c:forEach var="f" items="${files}">

										<tr>
											<td><%=count++%></td>
											<td><c:forEach var="t" items="${topics}">
													<c:if test="${t.topicId == f.topic_id}">
									                    ${t.topicName}
									                </c:if>
												</c:forEach></td>
											<td><a>${f.getFile_name()}</a></td>
											<td>${f.getFile_description()}</td>
											<td>${f.getFile_type() }</td>
											<td>${f.getDownload_count() }</td>
											<td>${f.getUploaded_at() }</td>
											<td><button class="btn btn-sm btn-primary">Download</button></td>
										</tr>
									</c:forEach>

								</tbody>
							</table>
						</div>
					</div>
					<!-- End of Main Content -->



				</div>
				<!-- End of Content Wrapper -->

			</div>
			<!-- End of Page Wrapper -->

			<!-- Scroll to Top Button-->
			<a class="scroll-to-top rounded" href="#page-top"> <i
				class="fas fa-angle-up"></i>
			</a>

			<!-- Logout Modal-->
			<div class="modal fade" id="logoutModal" tabindex="-1" role="dialog"
				aria-labelledby="exampleModalLabel" aria-hidden="true">
				<div class="modal-dialog" role="document">
					<div class="modal-content">
						<div class="modal-header">
							<h5 class="modal-title" id="exampleModalLabel">Ready to
								Leave?</h5>
							<button class="close" type="button" data-dismiss="modal"
								aria-label="Close">
								<span aria-hidden="true">×</span>
							</button>
						</div>
						<div class="modal-body">Select "Logout" below if you are
							ready to end your current session.</div>
						<div class="modal-footer">
							<button class="btn btn-secondary" type="button"
								data-dismiss="modal">Cancel</button>
							<a class="btn btn-primary" href="login.html">Logout</a>
						</div>
					</div>
				</div>
			</div>

			<c:import url="layout/script_dash.jsp" />
			<script
				src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
				integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
				crossorigin="anonymous"></script>
			<script>
			var modal = document.getElementById('staticBackdrop');
			modal.addEventListener('show.bs.modal', function (event) {
			    var button = event.relatedTarget;
			    var courseId = button.getAttribute('data-course-id');
			    modal.querySelector('input[name="courseId"]').value = courseId;
			});

		    function loadPage(element, controllerUrl, id, title) {
		        // Highlight active sidebar item
		        document.querySelectorAll("#accordionSidebar .nav-item").forEach(li => li.classList.remove("active"));
		        element.parentElement.classList.add("active");
		
		        // Build the URL with query parameters
		        let url = controllerUrl;
		        const params = [];
		        if (id) params.push("course_id=" + encodeURIComponent(id));
		        if (title) params.push("title=" + encodeURIComponent(title));
		        if (params.length > 0) {
		            url += "?" + params.join("&");
		        }
		
		        // AJAX request
		        const xhr = new XMLHttpRequest();
		        xhr.open('GET', url, true);
		        xhr.onreadystatechange = function() {
		            if (xhr.readyState === 4 && xhr.status === 200) {
		                document.getElementById('mainContent').innerHTML = xhr.responseText;
		            }
		        };
		        xhr.send();
		    }


</script>
</body>

</html>

