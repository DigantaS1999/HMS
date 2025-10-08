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
						<h1 class="h3 mb-0 text-gray-800">Booking History</h1>
					</div>

								<!-- Content Row -->
					<div class="row">
						<div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-12">
							<!-- DataTales Example -->
							<div class="card shadow mb-4">

								<div class="card-body">
									<div class="table-responsive">
										<table class="table table-bordered" id="customerBookingHistoryTable"
											width="100%" cellspacing="0">
											<thead>
												<tr>
													<th>Id</th>
													<th>Hotel Name</th>
													<th>Room Number</th>
													<th>Room Type</th>
													<th>checkIn</th>
													<th>checkOut</th>
													<th>Days</th>
													<th>Total Amount</th>
													
												</tr>
											</thead>

											<tbody>

											</tbody>
										</table>
									</div>
								</div>
							</div>
						</div>
						<input type="hidden" id="userId" value="${sessionScope.userData.userId}" />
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


//Call the dataTables jQuery plugin
$(document).ready(function() {
	loadBookingRooms();
	
});

function loadBookingRooms() {
	const userId = $("#userId").val();
	console.log("userId : "+userId);
	$.ajax({
		url : "${pageContext.request.contextPath}/booking/"+userId,
		type : "GET", // comma fixed here
		dataType : "json",
		headers: {
	        "Authorization": "Bearer " + token
	    },
		success : function(response) {
			console.log(response);

			const data = response.data;
		 	if (data.length > 0) {
				let rows = '';
				$.each(data, function(i, b) {
					rows += "<tr>" + "<td>" + b.bookingId + "</td>"
							+ "<td>" + b.hotel.hotelName + "</td>" + "<td>"
							+ b.room.roomNumber + "</td>" + "<td>"
							+ b.room.roomType + "</td>" + "<td>"
							+ b.checkIn + "</td>" +"<td>"
							+ b.checkOut + "</td>" +"<td>"
							+ b.days + "</td>" +"<td>"
							+ b.totalAmount + "</td>"  +
							"</tr>";
				});
				$("#customerBookingHistoryTable tbody").html(rows);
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
	$("#customerBookingHistoryTable").DataTable();
}


</script>

</body>
</html>