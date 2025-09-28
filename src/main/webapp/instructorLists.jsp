<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Instructors - Admin Dashboard</title>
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

			<c:import url="admin_layout/sideBar.jsp" />
			<!-- Main -->
			<main class="col py-0 d-flex flex-column min-vh-100">
				<!-- Top Navbar -->
				<header class="navbar navbar-light bg-white border-bottom px-3">
					<div
						class="d-flex w-100 justify-content-between align-items-center">
						<!-- Mobile Sidebar Toggle -->
						<button class="btn btn-outline-secondary d-md-none" type="button"
							data-bs-toggle="offcanvas" data-bs-target="#mobileSidebar">
							<i class="bi bi-list"></i>
						</button>
						<h5 class="fw-bold mb-0">Instructors</h5>
						<div class="d-flex align-items-center">
							<span class="me-2 fw-semibold">Admin</span> <img
								src="https://i.pravatar.cc/40"
								class="rounded-circle border border-primary border-2">
						</div>
					</div>
				</header>

				<!-- Body -->
				<div class="container-fluid p-4 flex-grow-1">
					<form action="users?mode=addInstructor" method="post" enctype="multipart/form-data">
    
    <!-- 🔹 Error message block -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger">
            ${error}
        </div>
    </c:if>

    <div class="mb-3 row">
        <label for="name" class="col-sm-3 col-form-label">Name</label>
        <div class="col-sm-9">
            <input type="text" name="userName" class="form-control" id="name" >
        </div>
    </div>

    <div class="mb-3 row">
        <label for="email" class="col-sm-3 col-form-label">Email</label>
        <div class="col-sm-9">
            <input type="text" name="email" class="form-control" id="email">
        </div>
    </div>

    <div class="mb-3 row">
        <label for="specialization" class="col-sm-3 col-form-label">Specialization</label>
        <div class="col-sm-9">
            <input type="text" name="specialization" class="form-control" id="specialization">
        </div>
    </div>

    <div class="mb-3">
        <label class="form-label">Choose Image</label>
        <input type="file" name="Imgfile" class="form-control" id="inputGroupFile02">
    </div>

     <input type="hidden" name="role" value="INSTRUCTOR">

    <button type="submit" class="btn btn-primary mt-3">
        <i class="bi bi-save"></i> Save Instructor
    </button>
</form>




					<div class="card shadow-sm border-0 mt-5">
						<div
							class="card-header bg-white d-flex justify-content-between align-items-center">
							<h5 class="mb-0">Instructor List</h5>						
						</div>
						<div class="card-body">
							<div class="table-responsive">
								<table class="table table-hover align-middle">
									<thead>
										<tr>
											<th>#</th>
											<th>Name</th>
											<th>Email</th>
											<th>Specialization</th>
											<th>Joined</th>
											<th>Status</th>
											<th>Actions</th>
										</tr>
									</thead>
									<tbody>
									<%int count=1;%>
									<c:forEach var="i" items="${instructors}">
									
										<tr>
											<td><%=count++ %></td>
											<td>${i.name}</td>
											<td>${i.email}</td>
											<td>${i.specialization}</td>
											<td>${i.created_at}</td>
											<td>
											  <c:if test="${i.status == 'pending'}">
											    <span class="badge bg-warning text-dark">Pending</span>
											  </c:if>
											  <c:if test="${i.status == 'active'}">
											    <span class="badge bg-success">Active</span>
											  </c:if>
											</td>
											<td>
												<button class="btn btn-sm btn-outline-warning" data-bs-toggle="modal"  data-bs-target="#modal-${i.user_id}">
													<i class="bi bi-envelope-check"></i>													
												</button>
												<button class="btn btn-sm btn-outline-primary">
													<i class="bi bi-pencil"></i>
												</button>
												<button class="btn btn-sm btn-outline-danger">
													<i class="bi bi-trash"></i>
												</button>
											</td>
											<!-- Modal -->
											<div class="modal fade" id="modal-${i.user_id}" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
											  <div class="modal-dialog">
											    <div class="modal-content">
											      <div class="modal-header">
											        <h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
											        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
											      </div>
											      <div class="modal-body">
											        <form action="users?mode=updatePwdForInstructor" method="post">
											        <input  value="${i.user_id}" type="hidden" class="form-control" id="username" name="user_id">
													  <div class="mb-3">
													    <label class="form-label">UserName</label>
													    <input value="${i.name}" type="text" class="form-control" id="username" name="username">
													  </div>
													
													  <div class="mb-3">
													    <label class="form-label">Password</label>
													    <div class="row g-2 align-items-center">
													      <div class="col-md-9">
													        <!-- make sure id and name exist so backend receives the value -->
													        <input type="password" class="form-control password-field" name="password" readonly>
													      </div>
													
													      <div class="col-md-3">
													        <!-- type="button" prevents form submit -->
													        <button type="button" class="btn btn-primary generateBtn">Generate</button>
													      </div>												 
													    </div>
													
													    <div class="form-check mt-2">
													      <input class="form-check-input showPwd" type="checkbox">
													      <label class="form-check-label" for="showPwd">Show password</label>
													    </div>
													  </div>
													
													  <button type="submit" class="btn btn-success" data-bs-dismiss="modal">Save changes</button>
													</form>
											      </div>
											      
											    </div>
											  </div>
											</div>
										</tr>
									</c:forEach>										
										</tbody>
								</table>
							</div>
						</div>
					</div>
				</div>

				<!-- Footer -->
				<footer
					class="bg-white border-top text-center py-3 small text-muted">
					© 2025, made with ❤️ using Bootstrap | <a href="#"
						class="text-decoration-none">Docs</a> · <a href="#"
						class="text-decoration-none">Support</a>
				</footer>
			</main>
		</div>
	</div>

	<!-- Mobile Sidebar  -->
	<div class="offcanvas offcanvas-start" tabindex="-1" id="mobileSidebar">
		<div class="offcanvas-header">
			<h5 class="offcanvas-title">Menu</h5>
			<button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
		</div>
		<div class="offcanvas-body">
			<ul class="nav flex-column">
				<li class="nav-item mb-2"><a href="admin.html" class="nav-link">Dashboard</a></li>
				<li class="nav-item mb-2"><a href="instructor.html"
					class="nav-link">Instructor Info</a></li>
				<li class="nav-item mb-2"><a href="courselist.html"
					class="nav-link">Course List</a></li>
				<li class="nav-item mb-2"><a href="courseadd.html"
					class="nav-link">Add Course</a></li>
				<li class="nav-item mb-2"><a href="#" class="nav-link">Customers</a></li>
			</ul>
		</div>
	</div>
	
	

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
	</script>
	<script>
	document.querySelectorAll('.generateBtn').forEach(btn => {
		  btn.addEventListener('click', function () {
		    const row = this.closest('.modal'); // find the modal where the button is
		    const pwdInput = row.querySelector('.password-field');

		    const length = 10;
		    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789@#$!";
		    let password = "";
		    for (let i = 0; i < length; i++) {
		      password += charset.charAt(Math.floor(Math.random() * charset.length));
		    }
		    pwdInput.value = password;
		  });
		});

		document.querySelectorAll('.showPwd').forEach(chk => {
		  chk.addEventListener('change', function () {
		    const row = this.closest('.modal');
		    const pwdInput = row.querySelector('.password-field');
		    pwdInput.type = this.checked ? 'text' : 'password';
		  });
		});

</script>
</body>
</html>
