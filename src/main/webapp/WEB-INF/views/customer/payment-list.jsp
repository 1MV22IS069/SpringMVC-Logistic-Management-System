<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Payments</title>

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
	max-width: 1200px;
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

/* Card */
.card {
	background: #ffffff;
	border-radius: 10px;
	padding: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

/* Error */
.error-message {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
	padding: 12px 15px;
	border-radius: 6px;
	margin-bottom: 20px;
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
	color: #ffffff;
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

/* Payment Code */
.payment-code {
	font-weight: bold;
	color: #2563eb;
}

/* Amount */
.amount {
	font-weight: bold;
	color: #111827;
}

/* Status */
.status {
	display: inline-block;
	padding: 5px 10px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
}

.status-pending {
	background: #fef3c7;
	color: #92400e;
}

.status-paid {
	background: #dbeafe;
	color: #1e40af;
}

.status-verified {
	background: #dcfce7;
	color: #166534;
}

.status-default {
	background: #e5e7eb;
	color: #374151;
}

/* Action */
.action-link {
	display: inline-block;
	padding: 7px 12px;
	background: #2563eb;
	color: #ffffff;
	text-decoration: none;
	border-radius: 5px;
	font-size: 12px;
	font-weight: bold;
}

.action-link:hover {
	background: #1d4ed8;
}

.waiting {
	color: #92400e;
	font-size: 13px;
}

.verified {
	color: #166534;
	font-size: 13px;
	font-weight: bold;
}

.empty-message {
	text-align: center;
	padding: 30px;
	color: #6b7280;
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

			<h1>My Payments</h1>

			<a href="${pageContext.request.contextPath}/customer/dashboard"
				class="btn btn-secondary"> ← Back to Dashboard </a>

		</div>


		<!-- Error Message -->

		<c:if test="${not empty error}">

			<div class="error-message">${error}</div>

		</c:if>


		<!-- Payment Table -->

		<div class="card">

			<div class="table-wrapper">

				<table>

					<thead>

						<tr>

							<th>Payment Code</th>
							<th>Shipment ID</th>
							<th>Amount</th>
							<th>Payment Method</th>
							<th>Transaction Reference</th>
							<th>Status</th>
							<th>Payment Date</th>
							<th>Action</th>

						</tr>

					</thead>

					<tbody>

						<c:choose>

							<c:when test="${not empty paymentList}">

								<c:forEach var="payment" items="${paymentList}">

									<tr>

										<!-- Payment Code -->

										<td class="payment-code">${payment.paymentCode}</td>


										<!-- Shipment ID -->

										<td>${payment.shipmentId}</td>


										<!-- Amount -->

										<td class="amount">${payment.amount}</td>


										<!-- Payment Method -->

										<td>${payment.paymentMethod}</td>


										<!-- Transaction Reference -->

										<td>${payment.transactionReference}</td>


										<!-- Status -->

										<td><c:choose>

												<c:when test="${payment.status == 'PENDING'}">

													<span class="status status-pending">
														${payment.status} </span>

												</c:when>

												<c:when test="${payment.status == 'PAID'}">

													<span class="status status-paid"> ${payment.status}
													</span>

												</c:when>

												<c:when test="${payment.status == 'VERIFIED'}">

													<span class="status status-verified">
														${payment.status} </span>

												</c:when>

												<c:otherwise>

													<span class="status status-default">
														${payment.status} </span>

												</c:otherwise>

											</c:choose></td>


										<!-- Payment Date -->

										<td>${payment.paymentDate}</td>


										<!-- Action -->

										<td><c:choose>

												<c:when test="${payment.status == 'PENDING'}">

													<a
														href="${pageContext.request.contextPath}/customer/payment/pay/${payment.paymentId}"
														class="action-link"> Make Payment </a>

												</c:when>

												<c:when test="${payment.status == 'PAID'}">

													<span class="waiting"> Waiting for admin
														verification </span>

												</c:when>

												<c:when test="${payment.status == 'VERIFIED'}">

													<span class="verified"> ✓ Payment Verified </span>

												</c:when>

												<c:otherwise>

													<span> — </span>

												</c:otherwise>

											</c:choose></td>

									</tr>

								</c:forEach>

							</c:when>

							<c:otherwise>

								<tr>

									<td colspan="8" class="empty-message">No payments found.</td>

								</tr>

							</c:otherwise>

						</c:choose>

					</tbody>

				</table>

			</div>

		</div>


		<!-- Footer -->

		<div class="footer">

			<a href="${pageContext.request.contextPath}/customer/home"
				class="btn btn-secondary"> ← Back to Dashboard </a>

		</div>

	</div>

</body>

</html>