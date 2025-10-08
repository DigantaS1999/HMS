<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<!-- JS and jQuery -->
<script src="<c:url value='/resources/vendor/jquery/jquery.min.js' />"></script>
<script src="<c:url value='/resources/vendor/bootstrap/js/bootstrap.bundle.min.js' />"></script>
<script src="<c:url value='/resources/vendor/jquery-easing/jquery.easing.min.js' />"></script>
<script src="<c:url value='/resources/js/sb-admin-2.min.js' />"></script>

<!-- Fonts and CSS -->
<link href="<c:url value='/resources/vendor/fontawesome-free/css/all.min.css' />" rel="stylesheet" type="text/css" />
<link href="https://fonts.googleapis.com/css?family=Nunito:200,300,400,600,700,800,900" rel="stylesheet">
<link href="<c:url value='/resources/css/sb-admin-2.min.css' />" rel="stylesheet" />

</head>
<body class="bg-gradient-primary">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-6">
            <div class="card o-hidden border-0 shadow-lg my-5">
                <div class="card-body p-0">
                    <div class="row">
                       <!--  <div class="col-lg-6 d-none d-lg-block bg-login-image"></div> -->
                        <div class="col-12">
                            <div class="p-5">
                                <div class="text-center">
                                    <h1 class="h4 text-gray-900 mb-4">Welcome Back!</h1>
                                </div>

                                <div class="form-container sign-in-container">
                                    <form id="loginForm">
                                        <h1>Sign in</h1>
                                        <span>or use your account</span>
                                        <div class="form-group">
                                            <input type="text" name="userName" class="form-control form-control-user" placeholder="Enter Username" required />
                                        </div>
                                        <div class="form-group">
                                            <input type="password" name="password" class="form-control form-control-user" placeholder="Enter Password" required />
                                        </div>
                                        <div class="form-group">
                                            <button type="submit" class="btn btn-primary btn-user btn-block">Sign In</button>
                                        </div>
                                    </form>
                                </div>

                                <hr>
                               <!--  <div class="text-center">
                                    <a class="small" href="forgot-password.html">Forgot Password?</a>
                                </div> -->
                                <div class="text-center">
                                    <a class="small" href="${pageContext.request.contextPath}/register">Create an Account!</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Corrected AJAX -->
<script type="text/javascript">
$(document).ready(function() {
    $("#loginForm").submit(function(e) {
        e.preventDefault(); // prevent default form submission

        $.ajax({
            url: "${pageContext.request.contextPath}/auth/login",
            type: "POST", // comma fixed here
            data: $(this).serialize(),
            xhrFields: { withCredentials: true },
            success: function(response) {
                console.log(response);
                if (response.status === "success") {
                    alert(response.message);
                    setTimeout(function() {
                        if (response.data.role === "ADMIN") {
                            window.location.href = "${pageContext.request.contextPath}/adminDashboard";
                        } else {
                            window.location.href = "${pageContext.request.contextPath}/customerDashboard";
                        }
                    }, 1500);
                } else {
                    alert(response.message);
                }
            },
            error: function(xhr) {
                let errorMessage = "Login failed. Please try again.";
                try {
                    const resp = JSON.parse(xhr.responseText);
                    if (resp.error) errorMessage = resp.error;
                } catch (e) {
                    if (xhr.responseText) errorMessage = xhr.responseText;
                }
                alert(errorMessage);
            }
        });
    });
});
</script>

</body>
</html>
