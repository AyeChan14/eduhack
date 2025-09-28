<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
            boolean isDashboardActive = requestURI.endsWith("student_dashboard.jsp") || requestURI.endsWith("/");
           
        %>
        <a href="student_dashboard.jsp" class="nav-link <%= isDashboardActive ? "active text-white bg-primary" : "text-dark" %>">
          <i class="bi bi-house me-2"></i> Dashboard
        </a>
      </li>

      <c:forEach var="c" items="${sessionScope.courses}">
    <li class="nav-item">
        <form method="post" action="instDashboard?mode=gotoStudentModule" class="nav-item">
            <!-- hidden inputs for course fields -->
            <input type="hidden" name="course_id" value="${c.course_id}">
            <input type="hidden" name="title" value="${c.title}">
            <!-- submit button styled like a link -->
            <button type="submit" class="btn btn-link nav-link p-2">
                
                <span>${c.title}</span>
            </button>
        </form>
    </li>
</c:forEach>
      
    </ul>
    <hr class="w-100 mt-auto">
    <div class="pb-3 small">
      <span class="text-muted">© 2025 Eskooley</span>
    </div>
  </div>
</nav>