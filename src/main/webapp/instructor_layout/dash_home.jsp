<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!-- Earnings (Monthly) Card Example -->
                        
                        	<c:forEach var="c" items="${courses}" >
                        	<div class="col-xl-3 col-md-6 mb-4">
                        	<a href="#" onclick="loadPage(this, 'dash_lectureDetail.jsp', '${c.course_id}')"">
                                <div class="card border-left-primary shadow h-100 py-2">
                                <div class="card-body">
                                    <div class="row no-gutters align-items-center">
                                        <div class="col mr-2">
                                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                                My Course</div>
                                            <div class="h5 mb-0 font-weight-bold text-gray-800">${c.title }</div>
                                        </div>
                                        <div class="col-auto">
                                            <i class="fas fa-calendar fa-2x text-gray-300"></i>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            </a>
                            </div>
                        	</c:forEach>

                </div>
                <!-- /.container-fluid -->
                <script>
    function loadPage(element, page, id) {
        
        document.querySelectorAll("#accordionSidebar .nav-item").forEach(li => li.classList.remove("active"));
        element.parentElement.classList.add("active");

        
        const xhr = new XMLHttpRequest();
        let url = page;
        if(id) url += "?id=" + id;

        xhr.open('GET', url, true);
        xhr.onreadystatechange = function() {
            if(xhr.readyState === 4 && xhr.status === 200) {
                document.getElementById('mainContent').innerHTML = xhr.responseText;
            }
        };
        xhr.send();
    }

</script>
                