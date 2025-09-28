<nav class="col-auto col-md-3 col-xl-2 px-sm-2 px-0 bg-white border-end min-vh-100 d-none d-md-block">
  <div class="d-flex flex-column align-items-sm-start px-3 pt-3 text-dark min-vh-100">
    <a href="#" class="d-flex align-items-center mb-3 mb-md-0 text-decoration-none">
      <span class="fs-4 fw-bold">Edu<span class="text-primary">Hack</span></span>
    </a>
    <hr class="w-100">
    <ul class="nav nav-pills flex-column mb-sm-auto mb-0 w-100">
      <li class="nav-item">
        <% 
            String requestURI = request.getRequestURI();
            String queryString = request.getQueryString();
            boolean isDashboardActive = requestURI.endsWith("adminDashboard.jsp") || requestURI.endsWith("/");
            boolean isInstructorActive = (queryString != null && queryString.contains("mode=showAllInstructor"));
            boolean isStudentActive = (queryString != null && queryString.contains("mode=showAllStudents"));
        %>
        <a href="admin_controller" class="nav-link <%= isDashboardActive ? "active text-white bg-primary" : "text-dark" %>">
          <i class="bi bi-house me-2"></i> Dashboard
        </a>
      </li>
      <li>
        <a href="users?mode=showAllInstructor" class="nav-link <%= isInstructorActive ? "active bg-primary text-white" : "text-dark" %>">
          <i class="bi bi-person me-2"></i> Instructor Info
        </a>
      </li>
      <li>
        <% 
            boolean isCoursesMenuOpen = requestURI.endsWith("courseLists.jsp") || requestURI.endsWith("addCourse.jsp"); 
        %>
        <a class="nav-link text-dark d-flex justify-content-between align-items-center <%= isCoursesMenuOpen ? "active bg-primary text-white" : "" %>" 
           data-bs-toggle="collapse" 
           href="#coursesMenu">
          <span><i class="bi bi-journal-text me-2"></i> Courses Info</span>
          <i class="bi bi-chevron-down small"></i>
        </a>
        <div class="collapse ps-4 <%= isCoursesMenuOpen ? "show" : "" %>" id="coursesMenu">
          <div class="list-group list-group-flush">
            <a href="course_controller?mode=showAllCourse" class="list-group-item list-group-item-action border-0 py-1 text-dark">Course List</a>
            <a href="addCourse?mode=insertInstructor" class="list-group-item list-group-item-action border-0 py-1 text-dark">Add Course</a>
          </div>
        </div>
      </li>
      <li>
      <a href="users?mode=showAllStudents" class="nav-link <%= isStudentActive ? "active bg-primary text-white" : "text-dark" %>">
          <i class="bi bi-people me-2"></i>Register Students
        </a>
        
      </li>
    </ul>
    <hr class="w-100 mt-auto">
    <div class="pb-3 small">
      <span class="text-muted">© 2025 Eskooley</span>
    </div>
  </div>
</nav>