<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Invoices</title>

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
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 25px;
	gap: 20px;
}

.header h1 {
	color: #1f2937;
	font-size: 30px;
}

/* Buttons */
.btn {
	display: inline-block;
	padding: 11px 18px;
	background: #2563eb;
	color: #ffffff;
	text-decoration: none;
	border-radius: 6px;
	font-size: 14px;
	font-weight: bold;
	transition: background 0.2s ease;
}

.btn:hover {
	background: #1d4ed8;
}

.btn-secondary {
	background: #6b7280;
}

.btn-secondary:hover {
	background: #4b5563;
}

.download-btn {
	background: #059669;
}

.download-btn:hover {
	background: #047857;
}

/* Card */
.card {
	background: #ffffff;
	border-radius: 10px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

/* Table */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
}

table {
	width: 100%;
	min-width: 700px;
	border-collapse: collapse;
}

thead {
	background: #1f2937;
	color: #ffffff;
}

th {
	padding: 13px 15px;
	text-align: left;
	font-size: 13px;
	white-space: nowrap;
}

td {
	padding: 13px 15px;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
}

tbody tr:hover {
	background: #f8fafc;
}

/* Invoice Number */
.invoice-number {
	font-weight: bold;
	color: #2563eb;
}

/* Amount */
.amount {
	font-weight: bold;
	color: #111827;
}

/* Empty State */
.empty-state {
	background: #ffffff;
	border-radius: 10px;
	padding: 50px 30px;
	text-align: center;
	color: #6b7280;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

.empty-icon {
	font-size: 42px;
	margin-bottom: 15px;
}

.empty-state h3 {
	color: #374151;
	margin-bottom: 8px;
}

.empty-state p {
	font-size: 14px;
}

/* Footer */
.footer {
	margin-top: 20px;
}

/* Responsive */
@media ( max-width : 768px) {
	body {
		padding: 20px;
	}
	.header {
		flex-direction: column;
		align-items: flex-start;
	}
	.header h1 {
		font-size: 24px;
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

		<div class="header">

			<h1>My Invoices</h1>

			<a href="${pageContext.request.contextPath}/customer"
				class="btn btn-secondary"> ← Back to Dashboard </a>

		</div>


		<!-- Empty State -->

		<c:if test="${empty invoiceList}">

			<div class="empty-state">

				<div class="empty-icon">📄</div>

				<h3>No Invoices Available</h3>

				<p>You currently do not have any invoices.</p>

			</div>

		</c:if>


		<!-- Invoice List -->

		<c:if test="${not empty invoiceList}">

			<div class="card">

				<div class="table-wrapper">

					<table>

						<thead>

							<tr>

								<th>Invoice Number</th>
								<th>Shipment ID</th>
								<th>Amount</th>
								<th>Invoice Date</th>
								<th>Action</th>

							</tr>

						</thead>

						<tbody>

							<c:forEach var="invoice" items="${invoiceList}">

								<tr>

									<!-- Invoice Number -->

									<td class="invoice-number">${invoice.invoiceNumber}</td>


									<!-- Shipment ID -->

									<td>${invoice.shipmentId}</td>


									<!-- Amount -->

									<td class="amount">${invoice.amount}</td>


									<!-- Invoice Date -->

									<td>${invoice.invoiceDate}</td>


									<!-- Download -->

									<td><a
										href="${pageContext.request.contextPath}/customer/invoice/${invoice.invoiceId}/download"
										class="btn download-btn"> ↓ Download PDF </a></td>

								</tr>

							</c:forEach>

						</tbody>

					</table>

				</div>

			</div>

		</c:if>


		<!-- Footer -->

		<div class="footer">

			<a href="${pageContext.request.contextPath}/customer/home"
				class="btn btn-secondary"> ← Back to Customer Dashboard </a>

		</div>

	</div>

</body>

</html>