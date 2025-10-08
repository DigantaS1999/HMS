<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<%@ include file="header.jsp"%>

<head>
<style>
.page {
	position: relative;
	padding: 30px;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 0;
	min-height: 80vh;
	/* background-image: url("<c:url value='/resources/img/hotel-main.jpg' />"); */
	background-color: #ffffff;
	background-position: center;
	background-size: cover;
	overflow: hidden;
}
</style>
</head>

<body id="page-top">

	<%@ include file="header.jsp"%>

	<!-- Page Wrapper -->
	<div id="wrapper">



		<!-- Content Wrapper -->
		<div id="content-wrapper" class="d-flex flex-column">

			<!-- Main Content -->
			<div id="content">

				<!-- Topbar -->
				<nav
					class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top shadow">
					<!-- Sidebar - Brand -->
					<a
						class="sidebar-brand d-flex align-items-center justify-content-center"
						href="#">
						<div class="sidebar-brand-icon rotate-n-15">
							<i class="fas fa-laugh-wink"></i>
						</div>
						<div class="sidebar-brand-text mx-3">HMS</div>
					</a>

					<!-- Topbar Navbar -->
					<ul class="navbar-nav ml-auto">
						<li class="nav-item no-arrow mx-1"><a
							href="${pageContext.request.contextPath}/login"
							class="d-sm-inline-block btn btn-sm btn-primary shadow-sm">
								Login </a></li>
						<li class="nav-item no-arrow mx-1"><a
							href="${pageContext.request.contextPath}/register"
							class="d-sm-inline-block btn btn-sm btn-primary shadow-sm">
								Register </a></li>
					</ul>

				</nav>
				<!-- End of Topbar -->


				<!-- Begin Page Content -->
				<div class="page">
					<h1 class="display-4 mb-2 text-gray-800 animated--grow-in">Hotel Management System</h1>
				</div>
				<!-- /.container-fluid -->

			</div>
			<!-- End of Main Content -->


		</div>
		<!-- End of Content Wrapper -->

	</div>
	<!-- End of Page Wrapper -->

	<!-- Scroll to Top Button-->
	<a class="scroll-to-top rounded" href="#page-top"> <i
		class="fas fa-angle-up"></i>
	</a>

	<!-- Bootstrap core JavaScript-->
	<script src="<c:url value='/resources/vendor/jquery/jquery.min.js' /> "></script>
	<script
		src="<c:url value='/resources/vendor/bootstrap/js/bootstrap.bundle.min.js' /> "></script>

	<!-- Core plugin JavaScript-->
	<script
		src="<c:url value='/resources/vendor/jquery-easing/jquery.easing.min.js' /> "></script>

	<!-- Custom scripts for all pages-->
	<script src="<c:url value='/resources/js/sb-admin-2.min.js' /> "></script>

	<!-- Page level plugins -->
	<%-- <script src="<c:url value='/resources/vendor/chart.js/Chart.min.js' /> "></script> --%>

	<!-- Page level custom scripts -->
	<%-- <script src="<c:url value='/resources/js/demo/chart-area-demo.js' /> "></script>
<script src="<c:url value='/resources/js/demo/chart-pie-demo.js' /> "></script> --%>

	<!-- Page level plugins -->
	<script
		src="<c:url value='/resources/vendor/datatables/jquery.dataTables.min.js' />"></script>
	<script
		src="<c:url value='/resources/vendor/datatables/dataTables.bootstrap4.min.js' />"></script>


</body>
</html>