<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<title>Admin Dashboard</title>

<style>
body {
	font-family: Arial, sans-serif;
	margin: 0;
	background: #f4f6f8;
}

.header {
	background: #1f2937;
	color: white;
	padding: 20px;
}

.container {
	padding: 30px;
}

.menu {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
}

.card {
	background: white;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
}

.card a {
	text-decoration: none;
	color: #2563eb;
	font-weight: bold;
}

.logout {
	padding: 11px 18px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
}
</style>

</head>

<body>

	<div class="header">

		<h1>Admin Dashboard</h1>

		<p>Welcome, ${pageContext.request.userPrincipal.name}</p>

	</div>

	<div class="container">

		<h2>Administration</h2>

		<div class="menu">

			<div class="card">

				<h3>Warehouses</h3>

				<a href="${pageContext.request.contextPath}/admin/warehouse">
					Manage Warehouse </a>

			</div>

			<div class="card">

				<h3>Drivers</h3>

				<a href="${pageContext.request.contextPath}/admin/driver/list">
					Manage Drivers </a>

			</div>

			<div class="card">

				<h3>Register Driver</h3>

				<a href="${pageContext.request.contextPath}/admin/driver/register">
					Register New Driver </a>

			</div>

			<div class="card">

				<h3>Vehicles</h3>

				<a href="${pageContext.request.contextPath}/admin/vehicle">
					Manage Vehicles </a>

			</div>

			<div class="card">

				<h3>Shipments</h3>

				<a href="${pageContext.request.contextPath}/admin/shipment">
					Manage Shipments </a>

			</div>

			<div class="card">

				<h3>Payments</h3>

				<a href="${pageContext.request.contextPath}/admin/payment">
					Manage Payments </a>

			</div>


		</div>

		<div class="logout">

			<form action="${pageContext.request.contextPath}/logout"
				method="post">

				<input type="hidden" name="${_csrf.parameterName}"
					value="${_csrf.token}" />

				<button class="logout" type="submit">Logout</button>

			</form>

		</div>

	</div>

</body>

</html>