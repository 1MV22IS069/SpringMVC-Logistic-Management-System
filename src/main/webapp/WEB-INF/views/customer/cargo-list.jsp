<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Cargo</title>

<style>
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	background: #f4f6f9;
	color: #1f2937;
	padding: 40px 20px;
}

.container {
	max-width: 1400px;
	margin: 0 auto;
}

/* Header */
.page-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
	gap: 20px;
}

.page-header h1 {
	font-size: 30px;
	color: #111827;
}

.subtitle {
	margin-top: 6px;
	color: #6b7280;
	font-size: 14px;
}

/* Buttons */
.btn {
	display: inline-block;
	padding: 11px 18px;
	border-radius: 7px;
	text-decoration: none;
	font-size: 14px;
	font-weight: 600;
	transition: 0.2s ease;
}

.btn-primary {
	background: #2563eb;
	color: white;
}

.btn-primary:hover {
	background: #1d4ed8;
}

.btn-secondary {
	background: #374151;
	color: white;
}

.btn-secondary:hover {
	background: #1f2937;
}

/* Card */
.card {
	background: white;
	border-radius: 12px;
	padding: 25px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

/* Table */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
}

table {
	width: 100%;
	min-width: 950px;
	border-collapse: collapse;
}

thead {
	background: #1f2937;
	color: white;
}

th {
	padding: 14px 12px;
	text-align: left;
	font-size: 13px;
	white-space: nowrap;
}

td {
	padding: 13px 12px;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
	white-space: nowrap;
}

tbody tr {
	transition: background 0.2s ease;
}

tbody tr:hover {
	background: #f8fafc;
}

.cargo-code {
	font-weight: bold;
	color: #2563eb;
}

/* Status */
.status {
	display: inline-block;
	padding: 5px 11px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 600;
	text-transform: uppercase;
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

.status-default {
	background: #e5e7eb;
	color: #374151;
}

/* Empty state */
.empty-state {
	text-align: center;
	padding: 45px 20px;
	color: #6b7280;
}

.empty-state-icon {
	font-size: 40px;
	margin-bottom: 12px;
}

.empty-state h3 {
	color: #374151;
	margin-bottom: 8px;
}

/* Footer */
.footer {
	margin-top: 22px;
}

/* Responsive */
@media ( max-width : 700px) {
	body {
		padding: 20px 12px;
	}
	.page-header {
		flex-direction: column;
		align-items: flex-start;
	}
	.page-header h1 {
		font-size: 25px;
	}
	.btn-primary {
		width: 100%;
		text-align: center;
	}
	.card {
		padding: 15px;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Page Header -->
		<div class="page-header">

			<div>
				<h1>My Cargo</h1>

				<p class="subtitle">View and track all your transportation
					requests.</p>
			</div>

			<a href="${pageContext.request.contextPath}/customer/cargo/new"
				class="btn btn-primary"> + Request New Transportation </a>

		</div>


		<!-- Cargo Table -->
		<div class="card">

			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Cargo ID</th>
							<th>Cargo Code</th>
							<th>Description</th>
							<th>Type</th>
							<th>Weight (kg)</th>
							<th>Quantity</th>
							<th>Source</th>
							<th>Destination</th>
							<th>Status</th>
						</tr>

					</thead>

					<tbody>

						<c:choose>

							<c:when test="${not empty cargoList}">

								<c:forEach var="cargo" items="${cargoList}">

									<tr>
										<td>${cargo.cargoId}</td>

										<td class="cargo-code">${cargo.cargoCode}</td>

										<td>${cargo.description}</td>

										<td>${cargo.cargoType}</td>

										<td>${cargo.weight}</td>

										<td>${cargo.quantity}</td>

										<td>${cargo.source}</td>

										<td>${cargo.destination}</td>

										<td><c:choose>

												<c:when test="${cargo.status == 'REQUESTED'}">
													<span class="status status-requested">
														${cargo.status} </span>
												</c:when>

												<c:when test="${cargo.status == 'AT_WAREHOUSE'}">
													<span class="status status-warehouse">
														${cargo.status} </span>
												</c:when>

												<c:when test="${cargo.status == 'IN_TRANSIT'}">
													<span class="status status-transit"> ${cargo.status}
													</span>
												</c:when>

												<c:when test="${cargo.status == 'DELIVERED'}">
													<span class="status status-delivered">
														${cargo.status} </span>
												</c:when>

												<c:when test="${cargo.status == 'CANCELLED'}">
													<span class="status status-cancelled">
														${cargo.status} </span>
												</c:when>

												<c:otherwise>
													<span class="status status-default"> ${cargo.status}
													</span>
												</c:otherwise>

											</c:choose></td>

									</tr>

								</c:forEach>

							</c:when>

							<c:otherwise>

								<tr>

									<td colspan="9">

										<div class="empty-state">

											<div class="empty-state-icon">📦</div>

											<h3>No Cargo Found</h3>

											<p>You haven't requested any transportation yet.</p>

										</div>

									</td>

								</tr>

							</c:otherwise>

						</c:choose>

					</tbody>

				</table>

			</div>

		</div>


		<!-- Back to Dashboard -->
		<div class="footer">

			<a href="${pageContext.request.contextPath}/customer/home"
				class="btn btn-secondary"> ← Back to Dashboard </a>

		</div>

	</div>

</body>

</html>