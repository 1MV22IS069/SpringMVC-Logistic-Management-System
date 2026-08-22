<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Dashboard</title>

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
	min-height: 100vh;
}

/* Header */
.topbar {
	background: #1f2937;
	color: white;
	padding: 18px 40px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.topbar h1 {
	font-size: 24px;
}

.logout-form {
	margin: 0;
}

.logout-btn {
	background: #dc2626;
	color: white;
	border: none;
	padding: 9px 16px;
	border-radius: 6px;
	cursor: pointer;
	font-size: 14px;
	font-weight: bold;
	transition: background 0.2s ease;
}

.logout-btn:hover {
	background: #b91c1c;
}

/* Main container */
.container {
	max-width: 1200px;
	margin: 35px auto;
	padding: 0 25px;
}

/* Welcome section */
.welcome-card {
	background: white;
	padding: 28px;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
	margin-bottom: 25px;
}

.welcome-card h2 {
	color: #1f2937;
	margin-bottom: 12px;
	font-size: 25px;
}

.welcome-card p {
	color: #6b7280;
	margin: 6px 0;
	font-size: 14px;
}

.customer-code {
	color: #2563eb;
}

/* Customer information */
.section-title {
	color: #1f2937;
	margin-bottom: 15px;
	font-size: 20px;
}

.info-card {
	background: white;
	border-radius: 12px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
	margin-bottom: 30px;
}

.info-table {
	width: 100%;
	border-collapse: collapse;
}

.info-table th {
	width: 200px;
	background: #f8fafc;
	color: #374151;
	text-align: left;
	padding: 14px;
	border-bottom: 1px solid #e5e7eb;
}

.info-table td {
	padding: 14px;
	border-bottom: 1px solid #e5e7eb;
	color: #4b5563;
}

/* Status */
.status {
	display: inline-block;
	padding: 5px 12px;
	border-radius: 20px;
	background: #dcfce7;
	color: #166534;
	font-size: 12px;
	font-weight: bold;
}

/* Services */
.services-section {
	margin-top: 10px;
}

.services-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 18px;
}

.service-card {
	background: white;
	padding: 25px;
	border-radius: 12px;
	text-decoration: none;
	color: #1f2937;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
	transition: transform 0.2s ease, box-shadow 0.2s ease, background 0.2s
		ease;
}

.service-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 7px 18px rgba(0, 0, 0, 0.12);
	background: #f8fafc;
}

.service-icon {
	font-size: 30px;
	margin-bottom: 12px;
}

.service-card h3 {
	font-size: 17px;
	margin-bottom: 7px;
	color: #1f2937;
}

.service-card p {
	color: #6b7280;
	font-size: 13px;
	line-height: 1.5;
}

.request {
	border-top: 4px solid #2563eb;
}

.cargo {
	border-top: 4px solid #16a34a;
}

.shipments {
	border-top: 4px solid #7c3aed;
}

.tracking {
	border-top: 4px solid #f59e0b;
}

.payments {
	border-top: 4px solid #0891b2;
}

.invoices {
	border-top: 4px solid #db2777;
}

/* Footer */
.footer {
	text-align: center;
	color: #9ca3af;
	font-size: 13px;
	padding: 30px 0;
}

/* Responsive styles */
@media ( max-width : 900px) {
	.services-grid {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 600px) {
	.topbar {
		padding: 16px 20px;
	}
	.topbar h1 {
		font-size: 20px;
	}
	.container {
		margin: 25px auto;
		padding: 0 15px;
	}
	.services-grid {
		grid-template-columns: 1fr;
	}
	.info-table th {
		width: 120px;
	}
	.info-table th, .info-table td {
		padding: 10px;
		font-size: 13px;
	}
}
</style>

</head>

<body>

	<!-- Header -->

	<header class="topbar">

		<h1>Customer Dashboard</h1>

		<form action="${pageContext.request.contextPath}/logout" method="post"
			class="logout-form">

			<button type="submit" class="logout-btn">Logout</button>

		</form>

	</header>

	<!-- Main content -->

	<main class="container">

		<!-- Welcome section -->

		<section class="welcome-card">

			<h2>Welcome, ${customer.fullName}!</h2>

			<p>
				Customer Code: <strong class="customer-code">
					${customer.customerCode} </strong>
			</p>

			<p>
				Username: <strong>
					${pageContext.request.userPrincipal.name} </strong>
			</p>

		</section>

		<!-- Customer information -->

		<section>

			<h2 class="section-title">Customer Information</h2>

			<div class="info-card">

				<table class="info-table">

					<tr>
						<th>Full Name</th>
						<td>${customer.fullName}</td>
					</tr>

					<tr>
						<th>Email</th>
						<td>${customer.email}</td>
					</tr>

					<tr>
						<th>Phone</th>
						<td>${customer.phone}</td>
					</tr>

					<tr>
						<th>Address</th>
						<td>${customer.address}</td>
					</tr>

					<tr>
						<th>Status</th>
						<td><span class="status"> ${customer.status} </span></td>
					</tr>

				</table>

			</div>

		</section>

		<!-- Customer services -->

		<section class="services-section">

			<h2 class="section-title">Customer Services</h2>

			<div class="services-grid">

				<!-- Transportation request -->

				<a href="${pageContext.request.contextPath}/customer/cargo/new"
					class="service-card request">

					<div class="service-icon">🚚</div>

					<h3>Request Transportation</h3>

					<p>Create a new transportation request for your cargo.</p>

				</a>

				<!-- Cargo management -->

				<a href="${pageContext.request.contextPath}/customer/cargo"
					class="service-card cargo">

					<div class="service-icon">📦</div>

					<h3>My Cargo</h3>

					<p>View and manage your registered cargo.</p>

				</a>

				<!-- Shipment management 

				<a href="${pageContext.request.contextPath}/customer/shipment"
					class="service-card shipments">

					<div class="service-icon">🚛</div>

					<h3>My Shipments</h3>

					<p>View your current and previous shipments.</p>

				</a> -->

				<!-- Shipment tracking 

				<a
					href="${pageContext.request.contextPath}/customer/shipments/track"
					class="service-card tracking">

					<div class="service-icon">📍</div>

					<h3>Track Shipment</h3>

					<p>Track the current status and progress of your shipment.</p>

				</a> -->

				<!-- Payment history -->

				<a href="${pageContext.request.contextPath}/customer/payment"
					class="service-card payments">

					<div class="service-icon">💳</div>

					<h3>My Payments</h3>

					<p>View your payment history and transaction details.</p>

				</a>

				<!-- Invoice management -->

				<a href="${pageContext.request.contextPath}/customer/invoice"
					class="service-card invoices">

					<div class="service-icon">🧾</div>

					<h3>My Invoices</h3>

					<p>View and manage your shipment invoices.</p>

				</a>

			</div>

		</section>

		<!-- Footer -->

		<footer class="footer"> Logistic Management System &copy;
			2026 </footer>

	</main>

</body>

</html>