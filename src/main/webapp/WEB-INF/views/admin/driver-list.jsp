<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Driver Management</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background: #f4f6f8;
	color: #1f2937;
}

.header {
	background: #1f2937;
	color: white;
	padding: 22px 40px;
}

.header h1 {
	margin: 0;
	font-size: 26px;
}

.header p {
	margin: 6px 0 0;
	color: #d1d5db;
	font-size: 14px;
}

.container {
	max-width: 1250px;
	margin: 40px auto;
	padding: 0 25px;
}

.page-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
}

.page-header h2 {
	margin: 0;
	font-size: 25px;
}

.page-header p {
	color: #6b7280;
	margin: 6px 0 0;
}

.btn {
	display: inline-block;
	padding: 11px 18px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
	border: none;
	cursor: pointer;
}

.btn-primary {
	background: #2563eb;
	color: white;
}

.btn-primary:hover {
	background: #1d4ed8;
}

.card {
	background: white;
	border-radius: 10px;
	padding: 25px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
	overflow-x: auto;
}

table {
	width: 100%;
	border-collapse: collapse;
}

th {
	background: #f3f4f6;
	color: #374151;
	text-align: left;
	padding: 14px;
	font-size: 13px;
	border-bottom: 2px solid #e5e7eb;
}

td {
	padding: 14px;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
	color: #4b5563;
}

tbody tr:hover {
	background: #f9fafb;
}

.code {
	font-weight: bold;
	color: #2563eb;
}

.status {
	display: inline-block;
	padding: 5px 10px;
	border-radius: 20px;
	background: #dcfce7;
	color: #166534;
	font-size: 12px;
	font-weight: bold;
}

.actions {
	display: flex;
	align-items: center;
	gap: 7px;
}

.action-btn {
	padding: 7px 11px;
	border-radius: 5px;
	text-decoration: none;
	font-size: 12px;
	font-weight: bold;
}

.view {
	background: #e0f2fe;
	color: #0369a1;
}

.edit {
	background: #fef3c7;
	color: #92400e;
}

.deactivate {
	background: #fee2e2;
	color: #991b1b;
	border: none;
	cursor: pointer;
}

.action-btn:hover {
	opacity: 0.8;
}

.empty {
	text-align: center;
	padding: 40px;
	color: #6b7280;
}

.back-link {
	display: inline-block;
	margin-top: 20px;
	color: #2563eb;
	text-decoration: none;
	font-weight: bold;
}

.back-link:hover {
	text-decoration: underline;
}

@media ( max-width : 800px) {
	.container {
		padding: 0 15px;
	}
	.page-header {
		flex-direction: column;
		align-items: flex-start;
		gap: 15px;
	}
	th, td {
		white-space: nowrap;
	}
}
</style>

</head>

<body>

	<div class="header">

		<h1>Logistics Management System</h1>

		<p>Driver Management</p>

	</div>


	<div class="container">

		<div class="page-header">

			<div>

				<h2>Active Drivers</h2>

				<p>Manage registered drivers and their details.</p>

			</div>

			<a class="btn btn-primary"
				href="${pageContext.request.contextPath}/admin/driver/register">
				+ Register New Driver </a>

		</div>


		<div class="card">

			<table>

				<thead>

					<tr>
						<th>ID</th>
						<th>Driver Code</th>
						<th>Name</th>
						<th>Phone</th>
						<th>License Number</th>
						<th>Status</th>
						<th>Actions</th>
					</tr>

				</thead>

				<tbody>

					<c:choose>

						<c:when test="${not empty drivers}">

							<c:forEach var="driver" items="${drivers}">

								<tr>

									<td>${driver.driverId}</td>

									<td class="code">${driver.driverCode}</td>

									<td>${driver.driverName}</td>

									<td>${driver.phone}</td>

									<td>${driver.licenseNumber}</td>

									<td><span class="status"> ${driver.status} </span></td>

									<td>

										<div class="actions">

											<a class="action-btn view"
												href="${pageContext.request.contextPath}/admin/driver/view/${driver.driverId}">
												View </a> <a class="action-btn edit"
												href="${pageContext.request.contextPath}/admin/driver/edit/${driver.driverId}">
												Edit </a>

											<form
												action="${pageContext.request.contextPath}/admin/driver/deactivate/${driver.driverId}"
												method="post" style="display: inline;">

												<button type="submit" class="action-btn deactivate"
													onclick="return confirm('Are you sure you want to deactivate this driver?');">
													Deactivate</button>

											</form>

										</div>

									</td>

								</tr>

							</c:forEach>

						</c:when>

						<c:otherwise>

							<tr>

								<td colspan="7" class="empty">No active drivers found.</td>

							</tr>

						</c:otherwise>

					</c:choose>

				</tbody>

			</table>

		</div>


		<a class="back-link"
			href="${pageContext.request.contextPath}/admin/dashboard"> ← Back
			to Admin Dashboard </a>

	</div>

</body>

</html>