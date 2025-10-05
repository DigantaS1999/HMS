<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet" type="text/css"
	href="<c:url value='/resources/css/login.css' />">
<script src="<c:url value='/resources/js/jquery-3.3.1.min.js' />"></script>
</head>
<body>

	<div class="container" id="container">
		<div class="form-container sign-up-container">
			<form id="registerForm">
				<h1>Create Account</h1>
				<input type="text" placeholder="Enter full name" name="name" /> 
				<input type="text" placeholder="Enter mobile number" name="mobileNo" /> 
				<input type="email" name="emailId" placeholder="Enter Email Id" /> 
				<input type="text" placeholder="Enter address" name="address" /> 
				<input type="text" name="adharNo" placeholder="Enter adhar number" /> 
				 <select name="role" class="form-select" required>
                        <option value="">Select role</option>
                        <option value="ADMIN">ADMIN</option>
                        <option value="CUSTOMER">CUSTOMER</option>
                    </select>
				<input type="text" name="userName" placeholder="Enter Username" /> 
				<input type="password" name="password" placeholder="Enter Password" />
				<button type="submit">Sign Up</button>
			</form>
		</div>
		<div class="form-container sign-in-container">
			<form id="loginForm">
				<h1>Sign in</h1>
				<span>or use your account</span> 
				<input type="text" name="userName" placeholder="Enter Username" /> 
				<input type="password" name="password" placeholder="Enter Password" />
				 <a href="#">Forgot your password?</a>
				<button type="submit">Sign In</button>
			</form>
		</div>
		<div class="overlay-container">
			<div class="overlay">
				<div class="overlay-panel overlay-left">
					<h1>Welcome Back!</h1>
					<p>To keep connected with us please login with your personal
						info</p>
					<button class="ghost" id="signIn">Sign In</button>
				</div>
				<div class="overlay-panel overlay-right">
					<h1>Hello, Friend!</h1>
					<p>Enter your personal details and start journey with us</p>
					<button class="ghost" id="signUp">Sign Up</button>
				</div>
			</div>
		</div>
	</div>

	<script type="text/javascript">
		const signUpButton = document.getElementById('signUp');
		const signInButton = document.getElementById('signIn');
		const container = document.getElementById('container');
		
		signUpButton.addEventListener('click', () => {
			container.classList.add("right-panel-active");
		});
		
		signInButton.addEventListener('click', () => {
			container.classList.remove("right-panel-active");
		});
		
		$(document).ready(function() {
            // Handle form submission with AJAX
            $("#loginForm").submit(function(e) {
                e.preventDefault();
                
                $.ajax({
                    url: "${pageContext.request.contextPath}/auth/login",
                    type: "POST",
                    data: $(this).serialize(),
                    xhrFields: { withCredentials: true },
                    success: function(response) {      
                        console.log(response);
                        if(response.status === "success"){
                        	 alert(response.message);
                        // Redirect after login
                        setTimeout(function() {
                        	if (response.data.role === "ADMIN") {
                                window.location.href = "${pageContext.request.contextPath}/adminDashboard";
                            } else {
                                window.location.href = "${pageContext.request.contextPath}/customerDashboard";
                            }
                        }, 1500);
                        }else{
                        	  alert(response.message);
                        }
                    },
                    error: function(xhr) {
                        // Show error message
                        let errorMessage = "Login failed. Please try again.";
                        try {
                            const resp = JSON.parse(xhr.responseText);
                            if (resp.error) errorMessage = resp.error;
                        } catch (e) {
                            if (xhr.responseText) errorMessage = xhr.responseText;
                        }
                  
                    }
                });
            });
            //register form
            
            $("#registerForm").submit(function(e) {
                e.preventDefault();
                
                if (!validateForm()) {
                    return;
                }
                
                $.ajax({
                    url: "${pageContext.request.contextPath}/auth/register",
                    type: "POST",
                    contentType: "application/json",
                    data: JSON.stringify({
                        name: $("input[name='name']").val(),
                        emailId: $("input[name='emailId']").val(),
                        mobileNo: $("input[name='mobileNo']").val(),
                        address: $("input[name='address']").val(),
                        adharNo: $("input[name='adharNo']").val(),
                        role: $("select[name='role']").val(),
                        userName: $("input[name='userName']").val(),
                        password: $("input[name='password']").val(),
                       
                    }),
                    success: function(response) {      
                        console.log(response);
                       
                        
                        if(response.status === "success"){
                        	 alert(response.message);
                        // Redirect after login
                        setTimeout(function() {
                        	 // Reset form after success
                            $("#registerForm")[0].reset();
                        	container.classList.remove("right-panel-active");
                        }, 1500);
                        }else{
                        	  alert(response.message);
                        }
                    },
                    error: function(xhr) {
                        // Show error message
                        let errorMessage = "Login failed. Please try again.";
                        try {
                            const resp = JSON.parse(xhr.responseText);
                            if (resp.error) errorMessage = resp.error;
                        } catch (e) {
                            if (xhr.responseText) errorMessage = xhr.responseText;
                        }
                  
                    }
                });
            });
            
		});
		
		   function validateForm() {
	            let isValid = true;
	            if (!validateUsername()) isValid = false;
	            if (!validateEmail()) isValid = false;
	            if (!validatePassword()) isValid = false;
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