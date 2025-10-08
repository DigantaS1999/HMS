<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<meta name="description" content="">
<meta name="author" content="">

<title>SB Admin 2 - Register</title>

<!-- Custom fonts for this template-->
<link
	href="<c:url value='/resources/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css' /> ">

<link
	href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i"
	rel="stylesheet">

<!-- Custom styles for this template-->
<link
	href="<c:url value='/resources/css/sb-admin-2.min.css" rel="stylesheet' /> ">

<!-- Bootstrap core JavaScript-->
<script src="<c:url value='/resources/vendor/jquery/jquery.min.js' />"></script>
<script
	src="<c:url value='/resources/vendor/bootstrap/js/bootstrap.bundle.min.js' />"></script>

<!-- Core plugin JavaScript-->
<script
	src="<c:url value='/resources/vendor/jquery-easing/jquery.easing.min.js' />"></script>

<!-- Custom scripts for all pages-->
<script src="<c:url value='/resources/js/sb-admin-2.min.js' />"></script>



</head>

<body class="bg-gradient-primary">

	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-6">
				<div class="card o-hidden border-0 shadow-lg my-5">
					<div class="card-body p-0">
						<!-- Nested Row within Card Body -->
						<div class="row">
							<!-- <div class="col-lg-5 d-none d-lg-block bg-register-image"></div> -->
							<div class="col-12">
								<div class="p-5">
									<div class="text-center">
										<h1 class="h4 text-gray-900 mb-4">Create an Account!</h1>
									</div>
									<form class="user" id="registerForm">
										<div class="form-group row">
											<div class="col-sm-6 mb-3 mb-sm-0">
												<input type="text" class="form-control form-control-user"
													placeholder="Enter full name" name="name" />
											</div>
											<div class="col-sm-6">

												<input type="text" class="form-control form-control-user"
													placeholder="Enter mobile number" name="mobileNo" />
											</div>
										</div>
										<div class="form-group row">
											<div class="col-sm-6 mb-3 mb-sm-0">
												<input type="email" class="form-control form-control-user"
													name="emailId" placeholder="Enter Email Id" />
											</div>

											<div class="col-sm-6">
												<select name="role" class="form-control" required>
													<option value="" selected>Select role</option>
													<option value="ADMIN">ADMIN</option>
													<option value="CUSTOMER">CUSTOMER</option>
												</select>
											</div>
										</div>
										<div class="form-group row">
											<div class="col-sm-6 mb-3 mb-sm-0">
												<input type="text" class="form-control form-control-user"
													placeholder="Enter address" name="address" />
											</div>
											<div class="col-sm-6">
												<input type="text" class="form-control form-control-user"
													name="adharNo" placeholder="Enter adhar number" />
											</div>
										</div>

										<div class="form-group row">
											<div class="col-sm-6 mb-3 mb-sm-0">

												<input type="text" class="form-control form-control-user"
													name="userName" placeholder="Enter Username" />
											</div>
											<div class="col-sm-6">
												<input type="password"
													class="form-control form-control-user" name="password"
													placeholder="Enter Password" />
											</div>
										</div>
										<button type="submit"
											class="btn btn-primary btn-user btn-block">Sign Up</button>
									</form>

									<hr>
									<div class="text-center">
										<a href="${pageContext.request.contextPath}/login">Already
											have an account? Login!</a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>

	</div>
	<script type="text/javascript">
		//register form

		$("#registerForm")
				.submit(
						function(e) {
							e.preventDefault();

							if (!validateForm()) {
								return;
							}

							$
									.ajax({
										url : "${pageContext.request.contextPath}/auth/register",
										type : "POST",
										contentType : "application/json",
										data : JSON
												.stringify({
													name : $(
															"input[name='name']")
															.val(),
													emailId : $(
															"input[name='emailId']")
															.val(),
													mobileNo : $(
															"input[name='mobileNo']")
															.val(),
													address : $(
															"input[name='address']")
															.val(),
													adharNo : $(
															"input[name='adharNo']")
															.val(),
													role : $(
															"select[name='role']")
															.val(),
													userName : $(
															"input[name='userName']")
															.val(),
													password : $(
															"input[name='password']")
															.val(),

												}),
										success : function(response) {
											console.log(response);

											if (response.status === "success") {
												alert(response.message);
												// Redirect after login

												// Reset form after success
												$("#registerForm")[0].reset();
												window.location.href = "${pageContext.request.contextPath}/login";

											} else {
												alert(response.message);
											}
										},
										error : function(xhr) {
											// Show error message
											let errorMessage = "Login failed. Please try again.";
											try {
												const resp = JSON
														.parse(xhr.responseText);
												if (resp.error)
													errorMessage = resp.error;
											} catch (e) {
												if (xhr.responseText)
													errorMessage = xhr.responseText;
											}

										}
									});
						});

		function validateForm() {
			let isValid = true;
			if (!validateUsername())
				isValid = false;
			if (!validateEmail())
				isValid = false;
			if (!validatePassword())
				isValid = false;
			return isValid;
		}

		function validateUsername() {
			const userName = $('input[name="userName"]').val().trim();
			const input = $('input[name="userName"]');

			if (userName.length < 3) {
				alert('Username must be at least 3 characters long');
				return false;
			}
			if (!/^[a-zA-Z0-9_]+$/.test(userName)) {
				alert('Username can only contain letters, numbers, and underscores');
				return false;
			}
			return true;
		}

		function validateEmail() {
			const email = $('input[name="emailId"]').val().trim();
			const input = $('input[name="emailId"]');

			const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
			if (!emailRegex.test(email)) {
				alert('Please enter a valid email address');
				return false;
			}
			return true;
		}

		function validatePassword() {
			const password = $('input[name="password"]').val();
			const input = $('input[name="password"]');

			if (password.length < 6) {
				alert('Password must be at least 6 characters long');
				return false;
			}
			return true;
		}
	</script>

</body>
</html>