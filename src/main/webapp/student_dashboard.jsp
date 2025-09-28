<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

  <div class="container-fluid">
    <div class="row flex-nowrap">

      <!-- Sidebar  -->
		<c:import url="layout/student_sidebar.jsp"/>
        

      
      <!-- Main Content -->
        <main class="col py-0 d-flex flex-column min-vh-100">

        <!-- Top Navbar -->
        <header class="navbar navbar-light bg-white border-bottom px-3">
            <div class="d-flex w-100 justify-content-between align-items-center">
            
            <!-- Mobile Menu Button -->
            <button class="btn btn-outline-primary d-md-none me-2" type="button" data-bs-toggle="offcanvas" data-bs-target="#mobileSidebar">
                <i class="bi bi-list"></i>
            </button>

            <!-- Search -->
            <form class="d-flex flex-grow-1 me-3">
                <input class="form-control me-2" type="search" placeholder="Search..." aria-label="Search">
                <button class="btn btn-outline-primary d-none d-sm-inline" type="submit"><i class="bi bi-search"></i></button>
            </form>

            <!-- Profile -->
            <div class="d-flex align-items-center">
                <span class="me-2 fw-semibold d-none d-sm-inline">Student</span>
                <img src="https://i.pravatar.cc/40" class="rounded-circle border border-primary border-2" alt="profile">
            </div>
            </div>
        </header>

        <!-- Dashboard Content -->
        <div class="container my-4 flex-grow-1">
            <h3 class="fw-bold">Welcome ${user.name} ❤️</h3>
            <p class="text-muted">Course overview</p>

            <!-- Filters -->
            <div class="d-flex flex-wrap align-items-center mb-4 gap-2">
                <select class="form-select w-auto">
                    <option>All</option>
                    <option>In Progress</option>
                    <option>Completed</option>
                </select>
                <input type="text" class="form-control flex-grow-1" placeholder="Search courses...">
                
            </div>

        <!-- Courses Grid -->
        <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
			<c:forEach var="c" items="${sessionScope.courses}">
			    <div class="col">
                <div class="card h-100 border-0 shadow-sm">
                    <img src="${c.imagePath}" class="card-img-top" style="width:100%; height:200px; object-fit:contain; background:#000;" alt="" alt="CS201">
                    <div class="card-body">
                    <h6 class="fw-semibold">${c.title}</h6>
                    <p class="text-muted small mb-2">${c.price}</p>
                    <div class="progress" style="height: 6px;">
                        <div class="progress-bar bg-primary" role="progressbar" style="width: 0%;" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
                    </div>
                    <p class="small text-muted mt-2 mb-0">0% complete</p>
                    </div>
                </div>
            </div>
			    </li>
			</c:forEach>
            
        </div>
        </div>

        <!-- Footer -->
        <footer class="bg-white border-top text-center py-3 small text-muted">
            © 2025, made with ❤️ using Bootstrap | <a href="#" class="text-decoration-none">Docs</a> · <a href="#" class="text-decoration-none">Support</a>
        </footer>
        </main>

    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    