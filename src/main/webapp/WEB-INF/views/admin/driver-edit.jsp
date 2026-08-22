<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Driver</title>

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
	max-width: 750px;
	margin: 45px auto;
	padding: 0 20px;
}

.card {
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
}

.card h2 {
	margin: 0 0 8px;
	font-size: 25px;
}

.description {
	margin-bottom: 30px;
	color: #6b7280;
	font-size: 14px;
}

.form-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

.form-group {
	margin-bottom: 5px;
}

.full {
	grid-column: span 2;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
	font-size: 14px;
	color: #374151;
}

input, select {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 14px;
	outline: none;
	background: white;
}

input:focus, select:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

.readonly {
	background: #f3f4f6;
	color: #6b7280;
}

.actions {
	margin-top: 30px;
	display: flex;
	gap: 12px;
}

.btn {
	padding: 12px 20px;
	border-radius: 6px;
	border: none;
	text-decoration: none;
	font-size: 14px;
	font-weight: bold;
	cursor: pointer;
}

.save {
	background: #2563eb;
	color: white;
}

.save:hover {
	background: #1d4ed8;
}

.cancel {
	background: #e5e7eb;
	color: #374151;
}

.cancel:hover {
	background: #d1d5db;
}

.info {
	margin-top: 25px;
	padding: 14px;
	background: #eff6ff;
	border-left: 4px solid #2563eb;
	color: #1e40af;
	font-size: 13px;
	border-radius: 4px;
}

@media ( max-width : 600px) {
	.container {
		margin: 25px auto;
	}
	.card {
		padding: 25px 20px;
	}
	.form-grid {
		grid-template-columns: 1fr;
	}
	.full {
		grid-column: span 1;
	}
	.actions {
		flex-direction: column;
	}
	.btn {
		text-align: center;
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

			<h2>Edit Driver</h2>

			<p class="description">Update the driver's information below.</p>

			<div th:if="${error}" class="alert alert-danger">
				<span th:text="${error}"></span>
			</div>


			<form method="post"
				action="${pageContext.request.contextPath}/admin/driver/update">

				<input type="hidden" name="driverId" value="${driver.driverId}" />


				<div class="form-grid">

					<div class="form-group">

						<label for="driverCode"> Driver Code </label> <input type="text"
							id="driverCode" name="driverCode" value="${driver.driverCode}"
							class="readonly" readonly />

					</div>


					<div class="form-group">

						<label for="driverName"> Driver Name </label> <input type="text"
							id="driverName" name="driverName" value="${driver.driverName}"
							required />

					</div>


					<div class="form-group">

						<label for="phone"> Phone </label> <input type="text" id="phone"
							name="phone" value="${driver.phone}" required />

					</div>


					<div class="form-group">

						<label for="licenseNumber"> License Number </label> <input
							type="text" id="licenseNumber" name="licenseNumber"
							value="${driver.licenseNumber}" required />

					</div>


				</div>


				<div class="info">Driver Code and Driver ID are
					system-generated and cannot be changed.</div>


				<div class="actions">

					<button type="submit" class="btn save">Save Changes</button>

					<a class="btn cancel"
						href="${pageContext.request.contextPath}/admin/driver/list">
						Cancel </a>

				</div>

			</form>

		</div>

	</div>

</body>

</html>