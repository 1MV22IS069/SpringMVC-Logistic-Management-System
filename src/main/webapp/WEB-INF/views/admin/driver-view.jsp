<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Driver Details</title>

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
}

.container {
	max-width: 800px;
	margin: 45px auto;
	padding: 0 20px;
}

.card {
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
}

.title-section {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 30px;
}

.title-section h2 {
	margin: 0;
	font-size: 25px;
}

.driver-code {
	background: #eff6ff;
	color: #1d4ed8;
	padding: 7px 12px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
}

.details {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 18px;
}

.detail {
	background: #f9fafb;
	padding: 16px;
	border-radius: 7px;
	border: 1px solid #e5e7eb;
}

.detail.full {
	grid-column: span 2;
}

.label {
	display: block;
	color: #6b7280;
	font-size: 12px;
	font-weight: bold;
	text-transform: uppercase;
	margin-bottom: 7px;
}

.value {
	font-size: 15px;
	font-weight: bold;
	color: #1f2937;
}

.status {
	display: inline-block;
	padding: 6px 12px;
	background: #dcfce7;
	color: #166534;
	border-radius: 20px;
	font-size: 12px;
}

.actions {
	margin-top: 30px;
	display: flex;
	gap: 12px;
}

.btn {
	padding: 11px 18px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
}

.edit {
	background: #2563eb;
	color: white;
}

.edit:hover {
	background: #1d4ed8;
}

.back {
	background: #e5e7eb;
	color: #374151;
}

.back:hover {
	background: #d1d5db;
}

@media ( max-width : 600px) {
	.container {
		margin: 25px auto;
	}
	.card {
		padding: 25px 20px;
	}
	.details {
		grid-template-columns: 1fr;
	}
	.detail.full {
		grid-column: span 1;
	}
	.title-section {
		flex-direction: column;
		align-items: flex-start;
		gap: 12px;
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

		<div class="card">

			<div class="title-section">

				<h2>Driver Details</h2>

				<span class="driver-code"> ${driver.driverCode} </span>

			</div>


			<div class="details">

				<div class="detail">

					<span class="label">Driver ID</span> <span class="value">
						${driver.driverId} </span>

				</div>


				<div class="detail">

					<span class="label">Driver Name</span> <span class="value">
						${driver.driverName} </span>

				</div>


				<div class="detail">

					<span class="label">Phone</span> <span class="value">
						${driver.phone} </span>

				</div>


				<div class="detail">

					<span class="label">License Number</span> <span class="value">
						${driver.licenseNumber} </span>

				</div>


				<div class="detail full">

					<span class="label">Status</span> <span class="status">
						${driver.status} </span>

				</div>

			</div>


			<div class="actions">

				<a class="btn edit"
					href="${pageContext.request.contextPath}/admin/driver/edit/${driver.driverId}">
					Edit Driver </a> <a class="btn back"
					href="${pageContext.request.contextPath}/admin/driver/list"> ←
					Back to Drivers </a>

			</div>

		</div>

	</div>

</body>

</html>