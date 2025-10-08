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
						<h1 class="h3 mb-0 text-gray-800">Rooms</h1>
					</div>

					<a href="#" class="btn btn-primary btn-icon-split mb-3" href="#"
						data-toggle="modal" data-target="#addRoomModal"> <span
						class="icon text-white-50"> <i class="fas fa-plus-square"></i>
					</span> <span class="text">Add Room</span>
					</a>


					<!-- Content Row -->
					<div class="row">
						<div class="col-12 col-sm-12 col-md-12 col-lg-12 col-xl-12">
							<!-- DataTales Example -->
							<div class="card shadow mb-4">

								<div class="card-body">
									<div class="table-responsive">
										<table class="table table-bordered" id="roomTable"
											width="100%" cellspacing="0">
											<thead>
												<tr>
													<th>Id</th>
													<th>Hotel Name</th>
													<th>Room Number</th>
													<th>Room Type</th>
													<th>Price</th>
													<th>Capacity</th>
													<th>Room Status</th>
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

	<div class="modal fade" id="addRoomModal" data-bs-backdrop="static"
		data-bs-keyboard="false" tabindex="-1" tabindex="-1"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog modal-md" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id = "formTitle">Add New Room</h5>
					<button class="close" type="button" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">×</span>
					</button>
				</div>
				<div class="modal-body">
					<form class="row g-3 needs-validation" id="addRoomForm" novalidate>
						<div class="col-md-6 mb-3">
							<label for="selectHotel" class="form-label">Select Hotel</label>
							<select name="selectHotel" id="selectHotel" class="form-control" required>
		                        <option value="">Select Hotel</option>
		                        
		                    </select>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="roomNumber" class="form-label">Room number</label> <input
								type="number" class="form-control" id="roomNumber" name="roomNumber"
								required>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="roomType" class="form-label">Room Type </label> <input
								type="text" class="form-control" id="roomType"
								name="roomType" required>
							<div class="valid-feedback">Looks good!</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="price" class="form-label">Room Rent</label> <input type="text" class="form-control"
								id="price" name="price" required>
							<div class="invalid-feedback"></div>

						</div>
						<div class="col-md-6 mb-3">
							<label for="capacity" class="form-label">Capacity</label> <input
								type="number" class="form-control" id="capacity" name="capacity"
								required>
							<div class="invalid-feedback">Please provide a valid city.
							</div>
						</div>
						<div class="col-md-6 mb-3">
							<label for="roomStatus" class="form-label">Room status</label> <input type="text" class="form-control"
								id="roomStatus" name="roomStatus" required>
							<div class="invalid-feedback"></div>

						</div>
						<input type="hidden" id="formAction" value="Add" />
							<input type="hidden" id="roomId" name="roomId" value="0" />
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


		let hotelList;

		// Call the dataTables jQuery plugin
		$(document).ready(function() {
			loadHotels();
			setTimeout(function() {
				loadRooms();
			}, 500);
			//Add hotel form
			$("#addRoomForm").submit(function(e) {
				e.preventDefault();
		
				
				const formAction = $("#addRoomForm #formAction").val();
				if(formAction === 'Add'){
					$.ajax({
						url : "${pageContext.request.contextPath}/room",
						type : "POST",
						contentType : "application/json",
						headers: {
					        "Authorization": "Bearer " + token
					    },
						 data: JSON.stringify({
						        "roomNumber": parseInt($("input[name='roomNumber']").val()),
						        "roomType": $("input[name='roomType']").val(),
						        "price": parseFloat($("input[name='price']").val()),
						        "capacity": parseInt($("input[name='capacity']").val()),
						        "roomStatus": $("input[name='roomStatus']").val(),
						         "hotelId": parseInt($("#selectHotel").val())
						    }),
						success : function(response) {
							console.log(response);
			
							if (response.status === "success") {
								alert(response.message);
							
									// Reset form after success
									$("#addRoomForm")[0].reset();
									location.reload();
							} else {
								alert(response.message);
							}
						},
						error : function(xhr) {
							// Show error message
							let errorMessage = "Failed to add room. Please try again.";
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

		function loadRooms() {
			$.ajax({
				url : "${pageContext.request.contextPath}/room",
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
						$.each(data, function(i, r) {
							console.log("hotelId ==> ",r.hotelId)
							rows += "<tr>" + "<td>" + r.roomId + "</td>"
									+ "<td>" + getHotelNameById(r.hotelId) + "</td>"
									+ "<td>" + r.roomNumber + "</td>" + "<td>"
									+ r.roomType + "</td>" + "<td>"
									+ r.price + "</td>" + "<td>"
									+ r.capacity + "</td>" 
									+ r.roomStatus + "</td>" +
									"<td>" +
									 "<div class='table-actions'>" +
				                     "<button class='btn btn-edit' onclick='editRoom(" + r.roomId + ")'>Edit</button>" +
				                     "<button class='btn btn-delete' onclick='deleteRoom(" + r.roomId + ")'>Delete</button>" +
				                 "</div>"  +
				             	"</td>" +
									"</tr>";
						});
						$("#roomTable tbody").html(rows);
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
			$("#roomTable").DataTable();
		}
		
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
					hotelList = response.data;
					
					const data = response.data;
					if (data.length > 0) {
						$.each(data, function(i, h) {
							 $('#selectHotel').append(
				                        $('<option>', {
				                            value: h.hotelId,
				                            text: h.hotelName
				                        })
				                    );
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
		 
		function getHotelNameById(hotelId) {
	        var hotel = hotelList.find(function(h) {
	            return h.hotelId === hotelId;
	        });
	        return hotel ? hotel.hotelName : '-';
	    }
	</script>

</body>

</html>