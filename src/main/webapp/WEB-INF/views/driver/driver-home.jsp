<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Driver Dashboard</title>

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
	max-width: 1100px;
	margin: 0 auto;
}

/* Header */
.header {
	background: #1f2937;
	color: white;
	padding: 30px;
	border-radius: 12px;
	margin-bottom: 25px;
}

.header h1 {
	font-size: 30px;
	margin-bottom: 8px;
}

.header p {
	color: #d1d5db;
	font-size: 15px;
}

/* Cards */
.card {
	background: #ffffff;
	border-radius: 10px;
	padding: 25px;
	margin-bottom: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

.card h2 {
	color: #1f2937;
	font-size: 21px;
	margin-bottom: 20px;
}

.card h3 {
	color: #374151;
	font-size: 17px;
	margin-bottom: 18px;
}

/* Details Grid */
.details-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 15px;
}

.detail-item {
	background: #f8fafc;
	border: 1px solid #e5e7eb;
	border-radius: 7px;
	padding: 15px;
}

.detail-label {
	display: block;
	color: #6b7280;
	font-size: 12px;
	font-weight: bold;
	text-transform: uppercase;
	margin-bottom: 6px;
}

.detail-value {
	color: #111827;
	font-size: 15px;
	font-weight: 600;
}

/* Status */
.status {
	display: inline-block;
	padding: 5px 10px;
	border-radius: 20px;
	background: #dcfce7;
	color: #166534;
	font-size: 12px;
	font-weight: bold;
}

/* Vehicle */
.vehicle-card {
	background: #eff6ff;
	border: 1px solid #bfdbfe;
	border-radius: 8px;
	padding: 20px;
}

.vehicle-card .details-grid {
	margin-top: 15px;
}

.no-vehicle {
	background: #fef3c7;
	color: #92400e;
	border: 1px solid #fde68a;
	padding: 15px;
	border-radius: 7px;
}

/* Operations */
.operations {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 15px;
}

.operation-link {
	display: block;
	padding: 18px;
	background: #2563eb;
	color: #ffffff;
	text-decoration: none;
	border-radius: 8px;
	font-weight: bold;
	text-align: center;
	transition: background 0.2s ease, transform 0.2s ease;
}

.operation-link:hover {
	background: #1d4ed8;
	transform: translateY(-2px);
}

.profile-link {
	background: #059669;
}

.profile-link:hover {
	background: #047857;
}

/* Footer */
.footer {
	display: flex;
	justify-content: flex-end;
	margin-top: 10px;
}

.logout-btn {
	border: none;
	padding: 11px 20px;
	background: #dc2626;
	color: white;
	border-radius: 6px;
	font-size: 14px;
	font-weight: bold;
	cursor: pointer;
	transition: background 0.2s ease;
}

.logout-btn:hover {
	background: #b91c1c;
}

/* Responsive */
@media ( max-width : 700px) {
	body {
		padding: 20px;
	}
	.details-grid, .operations {
		grid-template-columns: 1fr;
	}
	.header {
		padding: 22px;
	}
	.header h1 {
		font-size: 24px;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Dashboard Header -->

		<div class="header">

			<h1>Driver Dashboard</h1>

			<p>Welcome, ${driver.driverName}</p>

		</div>


		<!-- Driver Details -->

		<div class="card">

			<h2>Driver Details</h2>

			<div class="details-grid">

				<div class="detail-item">

					<span class="detail-label"> Driver Code </span> <span
						class="detail-value"> ${driver.driverCode} </span>

				</div>


				<div class="detail-item">

					<span class="detail-label"> Name </span> <span class="detail-value">
						${driver.driverName} </span>

				</div>


				<div class="detail-item">

					<span class="detail-label"> Phone </span> <span
						class="detail-value"> ${driver.phone} </span>

				</div>


				<div class="detail-item">

					<span class="detail-label"> License Number </span> <span
						class="detail-value"> ${driver.licenseNumber} </span>

				</div>


				<div class="detail-item">

					<span class="detail-label"> Status </span> <span class="status">
						${driver.status} </span>

				</div>

			</div>

		</div>


		<!-- Assigned Vehicle -->

		<div class="card">

			<h2>Assigned Vehicle</h2>

			<c:choose>

				<c:when test="${vehicle != null}">

					<div class="vehicle-card">

						<h3>${vehicle.vehicleCode}</h3>

						<div class="details-grid">

							<div class="detail-item">

								<span class="detail-label"> Vehicle Code </span> <span
									class="detail-value"> ${vehicle.vehicleCode} </span>

							</div>


							<div class="detail-item">

								<span class="detail-label"> Registration Number </span> <span
									class="detail-value"> ${vehicle.registrationNumber} </span>

							</div>


							<div class="detail-item">

								<span class="detail-label"> Vehicle Type </span> <span
									class="detail-value"> ${vehicle.vehicleType} </span>

							</div>


							<div class="detail-item">

								<span class="detail-label"> Capacity </span> <span
									class="detail-value"> ${vehicle.capacity} </span>

							</div>


							<div class="detail-item">

								<span class="detail-label"> Status </span> <span class="status">
									${vehicle.status} </span>

							</div>

						</div>

					</div>

				</c:when>


				<c:otherwise>

					<div class="no-vehicle">No vehicle has been assigned to you.

					</div>

				</c:otherwise>

			</c:choose>

		</div>


		<!-- Driver Operations -->

		<div class="card">

			<h2>Driver Operations</h2>

			<div class="operations">

				<a href="${pageContext.request.contextPath}/driver/shipment"
					class="operation-link"> 🚚 My Assigned Shipments </a>

			</div>

		</div> 


		<!-- Logout -->

		<div class="footer">

			<form action="${pageContext.request.contextPath}/logout"
				method="post">

				<input type="hidden" name="${_csrf.parameterName}"
					value="${_csrf.token}" />

				<button type="submit" class="logout-btn">Logout</button>

			</form>

		</div>

	</div>

</body>

</html>