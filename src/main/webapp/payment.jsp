<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>
    <div class="container">
  <main>
    <div class="py-5 text-center">
      <h2>Checkout form</h2>
      
    </div>

    <div class="row g-5">
      <div class="col-md-5 col-lg-6 order-md-last">
        <h4 class="d-flex justify-content-between align-items-center mb-3">
          <span class="text-primary">My Course</span>
         
        </h4>
        <div class="mb-3">
            <div class="card">
            <img src="${sessionScope.course.imagePath}" class="img-fluid" style="width:100%; height:200px; object-fit:contain; background:#000;" alt="">
            <div class="card-body">
                <div class="w-50 d-flex justify-content-between">
                <h5 class="card-title">${sessionScope.course.title}</h5>
                <h5><span class="badge bg-primary rounded-pill"><span>$</span>${sessionScope.course.price}</span></h5>
                </div>
                <p class="card-text">Some quick example text to build on the card title and make up the bulk of the card's content.</p>
                
            </div>
            </div>
        </div>
       
      </div>
      <div class="col-md-7 col-lg-6">
        <h4 class="mb-3">Billing address</h4>
        <form action="buy_controller?mode=payNow" class="needs-validation" method="post">
        <input type="hidden" name="course_id" value="${sessionScope.course.course_id}"/>
          <div class="row g-3">
            <div class="col-sm-6">
              <label for="firstName" class="form-label">First name</label>
              <input type="text" class="form-control" id="firstName" placeholder="" value="" >
              <div class="invalid-feedback">
                Valid first name is required.
              </div>
            </div>

            <div class="col-sm-6">
              <label for="lastName" class="form-label">Last name</label>
              <input type="text" class="form-control" id="lastName" placeholder="" value="" >
              <div class="invalid-feedback">
                Valid last name is required.
              </div>
            </div>

            </div>
          
          <hr class="my-4">

          <h4 class="mb-3">Payment Method</h4>

			<div class="my-3">
			  <div class="form-check">
			    <input id="kbz" name="payment" type="radio" class="form-check-input" checked required>
			    <label class="form-check-label" for="kbz">KBZ Pay</label>
			  </div>
			
			  <div class="form-check">
			    <input id="uab" name="payment" type="radio" class="form-check-input" required>
			    <label class="form-check-label" for="uab">UAB Pay</label>
			  </div>
			
			  <div class="form-check">
			    <input id="paypay" name="payment" type="radio" class="form-check-input" required>
			    <label class="form-check-label" for="paypay">Paypay</label>
			  </div>
			</div>

          <hr class="my-4">

          <button class="w-100 btn btn-primary btn-lg" type="submit">Pay Now!</button>
        </form>
      </div>
    </div>
  </main>
</div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>