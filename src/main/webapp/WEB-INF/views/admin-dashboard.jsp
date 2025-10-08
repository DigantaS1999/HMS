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
		<%@ include file="admin-sidebar.jsp"%>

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
					<div class="d-sm-flex align-items-center justify-content-start mb-3">
					<a href="#" class="btn btn-primary btn-icon-split mr-3" 
						data-toggle="modal" data-target="#addHotelModal"> <span
						class="icon text-white-50"> <i class="fas fa-plus-square"></i>
					</span> <span class="text">Add Hotel</span>
					</a>
					
					<a href="${pageContext.request.contextPath}/roomPage"
					 class="btn btn-primary btn-icon-split" > <span
						class="icon text-white-50"> <i class="fas fa-plus-square"></i>
					</span> <span class="text">Add Room</span>
					</a>
					</div>

					<!-- Content Row -->
					<div class="row">
						<div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-12">
							<!-- DataTales Example -->
							<div class="card shadow mb-4">

								<div class="card-body">
									<div class="table-responsive">
										<table class="table table-bordered" id="hotelTable"
											width="100%" cellspacing="0">
											<thead>
												<tr>
													<th>Id</th>
													<th>Hotel Name</th>
													<th>Address</th>
													<th>Mobile number</th>
													<th>City</th>
													<th>Action</th>
												</tr>
											</thead>

											<tbody>

											</tbody>
										</table>
									</div>
								</div>
							</div>
						</div>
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

	<div class="modal fade" id="addHotelModal" data-bs-backdrop="static"
		data-bs-keyboard="false" tabindex="-1" tabindex="-1"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-md" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id = "formTitle">Add New Hotel</h5>
					<button class="close" type="button" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">×</span>
					</button>
				</div>
				<div class="modal-body">
					<form class="row g-3 needs-validation" id="addHotelForm" novalidate>
						<div class="col-md-6 mb-3">
							<label for="hotelName" class="form-label">Hotel name</label> <input
								type="text" class="form-control" id="hotelName" name="hotelName"
								required>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="hotelAddress" class="form-label">Address </label> <input
								type="text" class="form-control" id="hotelAddress"
								name="hotelAddress" required>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="hotelMobileNo" class="form-label">Mobile
								Number</label> <input type="text" class="form-control"
								id="hotelMobileNo" name="hotelMobileNo" required>
							<div class="invalid-feedback"></div>

						</div>
						<div class="col-md-6 mb-3">
							<label for="hotelCity" class="form-label">City</label> <input
								type="text" class="form-control" id="hotelCity" name="hotelCity"
								required>
							<div class="invalid-feedback">Please provide a valid city.
							</div>
						</div>
						<input type="hidden" id="formAction" value="Add" />
							<input type="hidden" id="hotelId" name="hotelId" value="0" />
						<div class="col-md-6 mb-3">
							<button type="submit" class="btn btn-primary">Save</button>
						</div>
					</form>
				</div>

			</div>
		</div>
	</div>

	<script type="text/javascript">
	function getCookie(name) {
	    let match = document.cookie.match(new RegExp('(^| )' + name + '=([^;]+)'));
	    return match ? match[2] : null;
	}

	let token = getCookie("JWT-TOKEN");

		// Call the dataTables jQuery plugin
		$(document).ready(function() {
			loadHotels();
			

			//Add hotel form
			$("#addHotelForm").submit(function(e) {
				e.preventDefault();
		
				if (!validateForm()) {
					return;
				}
		
				const formAction = $("#addHotelForm #formAction").val();
				if(formAction === 'Add'){
					$.ajax({
						url : "${pageContext.request.contextPath}/hotel",
						type : "POST",
						contentType : "application/json",
						headers: {
					        "Authorization": "Bearer " + token
					    },
						data : JSON.stringify({
									hotelName : $(
											"input[name='hotelName']")
											.val(),
									hotelAddress : $(
											"input[name='hotelAddress']")
											.val(),
									hotelMobileNo : $(
											"input[name='hotelMobileNo']")
											.val(),
									hotelCity : $(
											"input[name='hotelCity']")
											.val(),
								}),
						success : function(response) {
							console.log(response);
			
							if (response.status === "success") {
								alert(response.message);
							
									// Reset form after success
									$("#addHotelForm")[0].reset();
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
				} else {
					$.ajax({
						url : "${pageContext.request.contextPath}/hotel",
						type : "PUT",
						contentType : "application/json",
						headers: {
					        "Authorization": "Bearer " + token
					    },
						data : JSON.stringify({
							hotelId : $(
							"input[name='hotelId']")
							.val(),
									hotelName : $(
											"input[name='hotelName']")
											.val(),
									hotelAddress : $(
											"input[name='hotelAddress']")
											.val(),
									hotelMobileNo : $(
											"input[name='hotelMobileNo']")
											.val(),
									hotelCity : $(
											"input[name='hotelCity']")
											.val(),
								}),
						success : function(response) {
							console.log(response);
			
							if (response.status === "success") {
								alert(response.message);
							
									// Reset form after success
									$("#addHotelForm")[0].reset();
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
				}
			});
			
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
						let rows = '';
						$.each(data, function(i, h) {
							rows += "<tr>" + "<td>" + h.hotelId + "</td>"
									+ "<td>" + h.hotelName + "</td>" + "<td>"
									+ h.hotelAddress + "</td>" + "<td>"
									+ h.hotelMobileNo + "</td>" + "<td>"
									+ h.hotelCity + "</td>" +
									"<td>" +
									 "<div class='table-actions'>" +
				                     "<button class='btn btn-edit' onclick='editHotel(" + h.hotelId + ")'>Edit</button>" +
				                     "<button class='btn btn-delete' onclick='deleteHotel(" + h.hotelId + ")'>Delete</button>" +
				                 "</div>"  +
				             	"</td>" +
									"</tr>";
						});
						$("#hotelTable tbody").html(rows);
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
			$("#hotelTable").DataTable();
		}

		
		function validateForm() {
			let isValid = true;
			if (!validateHotelName())
				isValid = false;
			return isValid;
		}

		function validateHotelName() {
			const userName = $('input[name="hotelName"]').val().trim();
			const input = $('input[name="hotelName"]');

			if (userName.length < 3) {
				alert('HotelName must be at least 3 characters long');
				return false;
			}

			return true;
		}
		
		function editHotel(hotelId) {
			 $.ajax({
			    url: "${pageContext.request.contextPath}/hotel/findById/" + hotelId,
			    method: "GET",
			    dataType: "json", // ensures JSON parsing
			    headers: {
			        "Authorization": "Bearer " + token
			    },
			    success: function(response) {
			    	console.log(response)
			    	const h = response.data;
			    	console.log(h);
			         $("#addHotelForm #hotelName").val(h.hotelName);
			        $("#addHotelForm #hotelAddress").val(h.hotelAddress);
			        $("#addHotelForm #hotelMobileNo").val(h.hotelMobileNo);
			        $("#addHotelForm #hotelCity").val(h.hotelCity);
			        $("#addHotelForm #formAction").val("Edit");
			        $("#addHotelForm #hotelId").val(hotelId);
			        
			        $("#addHotelForm #formTitle").text("Edit Hotel"); 
			        $("#addHotelModal").modal("show");
			    },
			    error: function(xhr, status, error) {
			        console.error("Error fetching event data:", status, error);
			    }
			}); 
		}
		
		function deleteHotel(hotelId) {
			if (confirm("Delete this hotel?")) {
				$.ajax({
					url: "${pageContext.request.contextPath}/hotel/" + hotelId,
					type: "DELETE",
						headers: {
					        "Authorization": "Bearer " + token
					    },
				}).done(function() {
					//loadEvents();
					alert("hotel deleted successfully!");
					location.reload();
				});
			}
		}
		 
	</script>

</body>

</html>