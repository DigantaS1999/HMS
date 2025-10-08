<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<%@ include file="header.jsp"%>

<head>
<style type="text/css">
h1 {
	font-size: 24px;
	font-weight: 400;
	text-align: center;
}

img {
	height: auto;
	max-width: 100%;
	vertical-align: middle;
}

.btn {
	color: #ffffff;
	padding: 0.8rem;
	font-size: 14px;
	text-transform: uppercase;
	border-radius: 4px;
	font-weight: 400;
	display: block;
	width: 100%;
	cursor: pointer;
	border: 1px solid rgba(255, 255, 255, 0.2);
	background: transparent;
}

.btn:hover {
	background-color: rgba(255, 255, 255, 0.12);
}

.cards {
	display: flex;
	flex-wrap: wrap;
	list-style: none;
	margin: 0;
	padding: 0;
}

.cards_item {
	display: flex;
	padding: 1rem;
}

@media ( min-width : 40rem) {
	.cards_item {
		width: 50%;
	}
}

.room_card {
	background-color: white;
	border-radius: 0.25rem;
	box-shadow: 0 20px 40px -14px rgba(0, 0, 0, 0.25);
	display: flex;
	flex-direction: column;
	overflow: hidden;
}

.card_content {
	padding: 1rem;
	background: silver;
}

.card_title {
	color: #ffffff;
	font-size: 1.1rem;
	font-weight: 700;
	letter-spacing: 1px;
	text-transform: capitalize;
	margin: 0px;
}

.card_text {
	color: #ffffff;
	font-size: 0.875rem;
	line-height: 1.5;
	margin-bottom: 1.25rem;
	font-weight: 400;
}
</style>
</head>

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
						<h1 class="h3 mb-0 text-gray-800">Room Booking</h1>
					</div>

					<!-- Content Row -->
					<div class="row">
						<ul class="cards">
							<c:forEach var="room" items="${roomList}" varStatus="status">
								<li class="cards_item">
									<div class="room_card">
										<div class="card_image">
											<img
												src="<c:url value='/resources/img/hotel${status.count}.jpg' />" />
										</div>
										<div class="card_content">
											<p class="d-none roomId">${room.roomId}</p>
											<h2 class="card_title">${room.roomNumber}</h2>
											<p class="card_text">${room.roomType}</p>
											
											<a href="#" class="btn btn-light" onclick="openBookingModal('${room.roomId}','${room.price}')">
											 <span class="text mr-2">Proceed</span>
												<span class="icon text-gray-600"> <i
													class="fas fa-arrow-right"></i>
											</span>
											</a>

										</div>
									</div>
								</li>
							</c:forEach>
						</ul>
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
		<div class="modal fade" id="bookRoomModal" data-bs-backdrop="static"
		data-bs-keyboard="false" tabindex="-1" tabindex="-1"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-md" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id = "formTitle">Room Booking</h5>
					<button class="close" type="button" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">×</span>
					</button>
				</div>
				<div class="modal-body">
					<form class="row g-3 needs-validation" id="bookRoomForm" novalidate>
						<div class="col-md-6 mb-3">
							<label for="checkIn" class="form-label">CheckIn </label> <input
								type="date" class="form-control" id="checkIn"
								name="checkIn" required>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="checkOut" class="form-label">CheckOut </label> <input
								type="date" class="form-control" id="checkOut"
								name="checkOut" required>
							<div class="invalid-feedback"></div>

						</div>
						<div class="col-md-6 mb-3">
							<label for="days" class="form-label">Select Days</label> <input
								type="text" class="form-control" id="days" name="days"
								 disabled="disabled">
							<div class="invalid-feedback">Please provide a valid city.
							</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="totalAmount" class="form-label">Total Amount</label> <input
								type="text" class="form-control" id="totalAmount" name="totalAmount"
								disabled="disabled">
							<div class="invalid-feedback">Please provide a valid city.
							</div>
						</div>
						
						<input type="hidden" id="userId" name="userId" value="${sessionScope.userData.userId}" />
							<input type="hidden" id="hotelId" name="hotelId" />
							<input type="hidden" id="roomId" name="roomId" />
						
						<div class="col-md-6 mb-3">
							<div class="d-flex align-items-center justify-content-center">
								<button type="submit" class="btn btn-primary">Book</button>
							</div>
						</div>
					</form>
				</div>

			</div>
		</div>
	</div>
	<!-- Scroll to Top Button-->
	<a class="scroll-to-top rounded" href="#page-top"> <i
		class="fas fa-angle-up"></i>
	</a>


	<script type="text/javascript">
	
	 	const today = new Date().toISOString().split('T')[0];
		document.getElementById('checkIn').setAttribute('min', today);
		document.getElementById('checkOut').setAttribute('min', today);
	    
	function getCookie(name) {
	    let match = document.cookie.match(new RegExp('(^| )' + name + '=([^;]+)'));
	    return match ? match[2] : null;
	}

	let token = getCookie("JWT-TOKEN");


		let hotelId, roomId;
		let roomPrice;
		window.onload = function() {
			// Get full URL path (e.g. /HotelManagementSystem/booking/5)
			var path = window.location.pathname.replace(/#/g, "");

			// Split by '/' and get the last part
			var parts = path.split('/');
			hotelId = parts[parts.length - 1];
			
			$('#hotelId').val(hotelId);
		};
		$(document).ready(function() {
			 $('#checkOut').on('change', calculateDays);
			 
			 $("#bookRoomForm").submit(function(e) {
				e.preventDefault();
		
				$.ajax({
					url : "${pageContext.request.contextPath}/booking",
					type : "POST",
					contentType : "application/json",
					headers: {
				        "Authorization": "Bearer " + token
				    },
					data : JSON.stringify({
								checkIn : $("input[name='checkIn']").val(),
								checkOut : $("input[name='checkOut']").val(),
								days : parseInt($("input[name='days']").val()),		
								totalAmount : parseFloat($("input[name='totalAmount']").val()),
								bookingStatus : "BOOKED",
								user : {
									userId : parseInt($("input[name='userId']").val()),
								},
								hotel : {
								hotelId : parseInt($("input[name='hotelId']").val()),
								},
								room : {
								roomId : parseInt($("input[name='roomId']").val()),
								}
								
							}),
					success : function(response) {
						console.log(response);
		
						if (response.status === "success") {
							alert(response.message);
						
								// Reset form after success
								$("#bookRoomForm")[0].reset();
								location.reload();
						} else {
							alert(response.message);
						}
					},
					error : function(xhr) {
						// Show error message
						let errorMessage = "Failed to add hotel. Please try again.";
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
		});
		
		 function calculateDays() {
             let fromDateVal = $('#checkIn').val();
             let toDateVal = $('#checkOut').val();

             // Validation: check if both dates are entered
             if (!fromDateVal || !toDateVal) {
                 alert("Please select both checkIn Date and checkOut Date.");
                 return;
             }
             
           /*   if (!validateFromDate(dateInput)) {
     		 	console.log("Date must be today or a future date.");
     		 } */

             let fromDate = new Date(fromDateVal);
             let toDate = new Date(toDateVal);

             // Validation: check if valid date objects
             if (isNaN(fromDate.getTime()) || isNaN(toDate.getTime())) {
                 alert("Please enter valid dates.");
                 return;
             }

             // Validation: To Date must not be before From Date
             if (toDate < fromDate) {
                 alert("checkOut Date cannot be earlier than checkIn Date.");
                 $('#result').text('');
                 return;
             }

             let diffTime = toDate.getTime() - fromDate.getTime();
             let diffDays = diffTime / (1000 * 60 * 60 * 24); // difference in days

             $('#days').val(diffDays);
             
             $('#totalAmount').val(roomPrice * diffDays);
         }
		
		function openBookingModal(roomId, price) {
            // Set value into form input
            $('#roomId').val(roomId);
            roomPrice = price;
            
            $("#bookRoomForm")[0].reset();
            
            // Open the Bootstrap modal
            $('#bookRoomModal').modal('show');
        }
		
		function validateDate(inputDate) {
		    // Get today's date and reset time to midnight for accurate comparison
		    const today = new Date();
		    today.setHours(0, 0, 0, 0);

		    // Convert input string to a Date object
		    const fromDate = new Date(inputDate);
		    fromDate.setHours(0, 0, 0, 0);

		    // Check if the date is today or in the future
		    if (fromDate < today) {
		        return false; // Invalid date
		    }
		    return true; // Valid date
		}

	</script>

</body>
</html>