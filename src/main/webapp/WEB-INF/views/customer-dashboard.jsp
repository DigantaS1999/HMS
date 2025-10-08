<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<%@ include file="header.jsp"%>

<body id="page-top">

	<%@ include file="header.jsp"%>

	<!-- Page Wrapper -->
	<div id="wrapper">
		<%@ include file="customer-sidebar.jsp"%>


		<!-- Content Wrapper -->
		<div id="content-wrapper" class="d-flex flex-column">

			<!-- Main Content -->
			<div id="content">
				<%@ include file="admin-topbar.jsp"%>

				<!-- Begin Page Content -->
				<div class="container-fluid">

					<!-- Page Heading -->
					<div
						class="d-sm-flex align-items-center justify-content-between mb-4">
						<h1 class="h3 mb-0 text-gray-800">Hotels</h1>
					</div>

					<!-- Content Row -->
					<div class="row" id="hotelListDiv">
					
					
					</div>
				</div>
				<!-- /.container-fluid -->

			</div>
			<!-- End of Main Content -->

			<%@ include file="footer.jsp"%>

		</div>
		<!-- End of Content Wrapper -->

	</div>
	<!-- End of Page Wrapper -->

	<!-- Scroll to Top Button-->
	<a class="scroll-to-top rounded" href="#page-top"> <i
		class="fas fa-angle-up"></i>
	</a>


	<script type="text/javascript">
	function getCookie(name) {
	    let match = document.cookie.match(new RegExp('(^| )' + name + '=([^;]+)'));
	    return match ? match[2] : null;
	}

	let token = getCookie("JWT-TOKEN");


		

		// Call the dataTables jQuery plugin
		$(document).ready(function() {
			loadHotels();
		});
		
		function loadHotels() {
			$.ajax({
				url : "${pageContext.request.contextPath}/hotel",
				type : "GET", // comma fixed here
				dataType : "json",
				headers: {
			        "Authorization": "Bearer " + token
			    },
				success : function(response) {
					console.log(response);

					const data = response.data;
					if (data.length > 0) {
						$.each(data, function(i, h) {
							if(h.rooms.length>0){
								const url = "${pageContext.request.contextPath}/booking/roomBooking/"+h.hotelId;
								$('#hotelListDiv').append(`
									<div class="col-xl-3 col-md-6 mb-4">
										<a class="nav-link"
										href="`+url+`">
									<div class="card border-left-primary shadow h-100 py-2">
										<div class="card-body">
											<div class="row no-gutters align-items-center">
												<div class="col mr-2">
													<div
														class="text-sm font-weight-bold text-primary text-uppercase mb-1">
														`+h.hotelName+`</div>
														<div
														class="text-xs font-weight-bold text-info text-uppercase mb-1">Address : `+h.hotelAddress+`
													</div>
														<div
														class="text-xs font-weight-bold text-info text-uppercase mb-1">Rooms : `+h.rooms.length+`
													</div>
												</div>
												<div class="col-auto">
													<i class="fas fa-calendar fa-2x text-gray-300"></i>
												</div>
											</div>
										</div>
									</div>
									</a></div> `);
							}
						});
					}
				},
				error : function(xhr) {
					let errorMessage = "Login failed. Please try again.";
					try {
						const resp = JSON.parse(xhr.responseText);
						if (resp.error)
							errorMessage = resp.error;
					} catch (e) {
						if (xhr.responseText)
							errorMessage = xhr.responseText;
					}
					alert(errorMessage);
				}
			});
		
		}
	 
	</script>

</body>
</html>