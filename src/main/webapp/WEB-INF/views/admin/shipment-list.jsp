<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Shipment Management</title>

<style>
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	background: #f4f6f9;
	color: #333;
	padding: 40px;
}

.container {
	max-width: 1400px;
	margin: 0 auto;
}

.header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
}

.header h1 {
	color: #1f2937;
	font-size: 30px;
}

.btn {
	display: inline-block;
	padding: 11px 18px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	border-radius: 6px;
	font-size: 14px;
	font-weight: bold;
	transition: background 0.2s;
}

.btn:hover {
	background: #1d4ed8;
}

.card {
	background: white;
	border-radius: 10px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

.table-wrapper {
	width: 100%;
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 1200px;
}

thead {
	background: #1f2937;
	color: white;
}

th {
	padding: 13px 12px;
	text-align: left;
	font-size: 13px;
	white-space: nowrap;
}

td {
	padding: 12px;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
	white-space: nowrap;
}

tbody tr:hover {
	background: #f8fafc;
}

.shipment-code {
	font-weight: bold;
	color: #2563eb;
}

.status {
	display: inline-block;
	padding: 5px 10px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
}

.status-active {
	background: #dcfce7;
	color: #166534;
}

.status-pending {
	background: #fef3c7;
	color: #92400e;
}

.status-delivered {
	background: #dbeafe;
	color: #1e40af;
}

.status-cancelled {
	background: #fee2e2;
	color: #991b1b;
}

.empty-message {
	text-align: center;
	padding: 30px;
	color: #6b7280;
}

.footer-link {
	margin-top: 20px;
}
</style>

</head>

<body>

	<div class="container">

		<!-- Page Header -->
		<div class="header">

			<h1>Shipment Management</h1>

			<a href="${pageContext.request.contextPath}/admin/shipment/add"
				class="btn"> + Create Shipment </a>

		</div>


		<!-- Shipment Table -->
		<div class="card">

			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Shipment Code</th>
							<th>Customer ID</th>
							<th>Cargo ID</th>
							<th>Warehouse ID</th>
							<th>Vehicle ID</th>
							<th>Driver ID</th>
							<th>Source</th>
							<th>Destination</th>
							<th>Weight</th>
							<th>Quantity</th>
							<th>Shipping Cost</th>
							<th>Status</th>
							<th>Created Date</th>
						</tr>

					</thead>

					<tbody>

						<c:choose>

							<c:when test="${not empty shipmentList}">

								<c:forEach var="shipment" items="${shipmentList}">

									<tr>

										<td class="shipment-code">${shipment.shipmentCode}</td>

										<td>${shipment.customerId}</td>

										<td>${shipment.cargoId}</td>

										<td>${shipment.warehouseId}</td>

										<td>${shipment.vehicleId}</td>

										<td>${shipment.driverId}</td>

										<td>${shipment.source}</td>

										<td>${shipment.destination}</td>

										<td>${shipment.weight}</td>

										<td>${shipment.quantity}</td>

										<td>${shipment.shippingCost}</td>

										<td><c:choose>

												<c:when test="${shipment.status.name() == 'ACTIVE'}">
													<span class="status status-active">
														${shipment.status} </span>
												</c:when>

												<c:when test="${shipment.status.name() == 'PENDING'}">
													<span class="status status-pending">
														${shipment.status} </span>
												</c:when>

												<c:when test="${shipment.status.name() == 'DELIVERED'}">
													<span class="status status-delivered">
														${shipment.status} </span>
												</c:when>

												<c:when test="${shipment.status.name() == 'CANCELLED'}">
													<span class="status status-cancelled">
														${shipment.status} </span>
												</c:when>

												<c:otherwise>
													<span class="status"> ${shipment.status} </span>
												</c:otherwise>

											</c:choose></td>

										<td>${shipment.createdDate}</td>

									</tr>

								</c:forEach>

							</c:when>

							<c:otherwise>

								<tr>
									<td colspan="13" class="empty-message">No shipments found.
									</td>
								</tr>

							</c:otherwise>

						</c:choose>

					</tbody>

				</table>

			</div>

		</div>


		<!-- Back Link -->
		<div class="footer-link">

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="btn"> ← Back to Dashboard </a>

		</div>

	</div>

</body>

</html>