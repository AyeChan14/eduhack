<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css"
	rel="stylesheet">
</head>
</head>
<body>
<div class="container-fluid">
		<div class="row flex-nowrap">

			<c:import url="admin_layout/sideBar.jsp" />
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
											<th>Joined</th>
											<th>Status</th>
											<th>Actions</th>
										</tr>
									</thead>
									<tbody>
									<%int count=1;%>
									<c:forEach var="i" items="${allstudents}">
									
										<tr>
											<td><%=count++ %></td>
											<td>${i.name}</td>
											<td>${i.email}</td>
											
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
												<button class="btn btn-sm btn-outline-primary">
													<i class="bi bi-pencil"></i>
												</button>
												<button class="btn btn-sm btn-outline-danger">
													<i class="bi bi-trash"></i>
												</button>
											</td>
											
											</tr>
									</c:forEach>										
										</tbody>
								</table>
							</div>
						</div>
					</div>

</div>
</div>
<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
	</script>
</body>
</html>