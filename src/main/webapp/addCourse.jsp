<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add Course - Admin Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
  <div class="container-fluid">
    <div class="row flex-nowrap">

      <c:import url="admin_layout/sideBar.jsp"/>
      <!-- Main -->
      <main class="col px-0 d-flex flex-column min-vh-100">
        <!-- Top Navbar -->
        <header class="navbar navbar-light bg-white border-bottom sticky-top px-3">
          <button class="btn btn-outline-primary d-md-none me-2" type="button" data-bs-toggle="collapse" data-bs-target="#sidebarMenu">
            <i class="bi bi-list"></i>
          </button>
          <h5 class="fw-bold mb-0">Add Courses</h5>
          <div class="d-flex align-items-center ms-auto">
            <span class="me-2 fw-semibold">Admin</span>
            <img src="https://i.pravatar.cc/40" class="rounded-circle border border-primary border-2">
          </div>
        </header>

        <!-- Page Content -->
        <div class="container p-4 flex-grow-1">
        <div class = "row">
        <div class="col-md-8">
        <div class="card shadow-sm border-0">
            <div class="card-body">
              <form action="addCourse?mode=add_course"  method="post" enctype="multipart/form-data">
                <div class="mb-3">
                  <label class="form-label">Course Title</label>
                  <input type="text" name="title" class="form-control" placeholder="Enter course title">
                </div>
                <div class="mb-3">
                  <label class="form-label">Course Price</label>
                  <input type="number" name="price" class="form-control" placeholder="Enter course price">
                </div>
                <div class="mb-3">
                  <label class="form-label">Course Duration(Weeks)</label>
                  <input type="number" name="duration" class="form-control" placeholder="Enter course duration">
                </div>
                <div class="row">
                  <div class="col-md-6 mb-3">
                    <label class="form-label">Instructor</label>
                    <select class="form-select" name="instructorId">
                      <option selected disabled>Select Instructor</option>
                     	<c:forEach var="i" items="${instructors}">
                     	<option  value="${i.user_id}">${i.name}</option>
                      
                     	</c:forEach>
                    </select>
                  </div>
                  
                </div>
                <div class="mb-3">
                  <label class="form-label">Description</label>
                  <textarea name="description" class="form-control" rows="4" placeholder="Course description"></textarea>
                </div>
                <div class="mb-3">   
                <label class="form-label">Choose Image</label>               
                <input type="file" name="file" class="form-control" id="inputGroupFile02">  				                
                </div>
                <button type="submit" class="btn btn-primary"><i class="bi bi-save"></i> Save Course</button>
              </form>
            </div>
          </div>
        
        </div>
        </div>
          </div>

        <!-- Footer -->
        <footer class="bg-white border-top text-center py-3 small text-muted">
          © 2025, made with ❤️ using Bootstrap | 
          <a href="#" class="text-decoration-none">Docs</a> · 
          <a href="#" class="text-decoration-none">Support</a>
        </footer>
      </main>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    