<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header id="header" class="header d-flex align-items-center fixed-top">
    <div class="container-fluid container-xl position-relative d-flex align-items-center">

      <a href="index.html" class="logo d-flex align-items-center me-auto">
        <!-- Uncomment the line below if you also wish to use an image logo -->
        <!-- <img src="assets/img/logo.png" alt=""> -->
        <h1 class="sitename">EduHack</h1>
      </a>

      <nav id="navmenu" class="navmenu">
        <ul>
          <li><a href="home_controller" class="active">Home</a></li>
          <li><a href="#about">About</a></li>
          <li><a href="#courses">Courses</a></li>
          <li><a href="#instructor">Instructors</a></li>
          <li><a href="#contact">Contact</a></li>
        </ul>
        <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
      </nav>

		<c:choose>
		    <c:when test="${sessionScope.user == null}">
		        <!-- Not logged in -->
		        <a class="cta-btn" href="login">Login</a>
		        <a class="cta-btn" href="register.jsp">Sign Up</a>
		    </c:when>
		    <c:when test="${sessionScope.user != null && sessionScope.course == null && sessionScope.user.getRole().name()=='STUDENT' && sessionScope.hasCourses == 'false'}">
		        <a class="cta-btn" href="logout">Logout</a>
		    </c:when>
		    <c:when test="${sessionScope.user != null && sessionScope.user.getRole().name()=='INSTRUCTOR'}">
		        <a class="cta-btn" href="logout">Logout</a>
		        <a class="cta-btn" href="users?mode=goToDashboard">DashBoard</a>
		    </c:when>
		    <c:when test="${sessionScope.user != null && sessionScope.user.getRole().name()=='STUDENT' && sessionScope.hasCourses == 'true'}">
		       <!-- Logged in -->
		        <a class="cta-btn" href="logout">Logout</a>
		        <a class="cta-btn" href="users?mode=goToDashboard">DashBoard</a>
		    </c:when>
		    <c:otherwise>
		    <a class="cta-btn" href="logout">Logout</a>
		    </c:otherwise>
		    
		</c:choose>
		
	
      

    </div>
  </header>