<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Course List - Admin Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">
  <div class="container-fluid">
    <div class="row flex-nowrap">

      <c:import url="admin_layout/sideBar.jsp" />
      <!-- Main Content -->
      <main class="col-md-9 ms-sm-auto col-xl-10 px-md-4 d-flex flex-column min-vh-100">
        <!-- Top Navbar -->
        <header class="navbar navbar-light bg-white border-bottom sticky-top px-3">
          <button class="btn btn-outline-primary d-md-none me-2" type="button" data-bs-toggle="collapse" data-bs-target="#sidebarMenu">
            <i class="bi bi-list"></i>
          </button>
          <h5 class="fw-bold mb-0">Courses</h5>
          <div class="d-flex align-items-center ms-auto">
            <span class="me-2 fw-semibold">Admin</span>
            <img src="https://i.pravatar.cc/40" class="rounded-circle border border-primary border-2">
          </div>
        </header>

        <!-- Body -->
        <div class="container-fluid p-4 flex-grow-1">
          <div class="card shadow-sm border-0">
            
            <div class="card-body">
              <!-- Responsive Table -->
              <div class="table-responsive">
                <table class="table table-hover align-middle">
                  <thead class="table-dark">
                    <tr>
                      <th>#</th>
                      <th>Course</th>
                      <th>Instructor</th>
                      <th>Price</th>
                      <th>Duration</th>
                      <th>Students</th>
                      <th>Time</th>
                      <th class="text-center">Actions</th>
                    </tr>
                  </thead>
                  <tbody>
                  <%int count =1; %>
                  <c:forEach var="c" items="${courses}">
                  <tr>
                      <td><%=count++ %></td>
                      <td>${c.title}</td>
                      <td>John Doe</td>                      
                      <td>${c.price}</td>
                      <td>${c.duration}</td>
                      <td>20</td>
                      <td>${c.created_at}</td>
                      <td class="text-center">
                        <button class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></button>
                        <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                      </td>
                    </tr>
                  </c:forEach>                  
                  </tbody>
                </table>
              </div>
              <!-- End Responsive Table -->
            </div>
          </div>
        </div>

        <!-- Footer -->
        <footer class="bg-white border-top text-center py-3 small text-muted mt-auto">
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
    