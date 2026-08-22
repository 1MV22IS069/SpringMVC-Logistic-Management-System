<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Payment Management</title>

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
	max-width: 1500px;
	margin: 0 auto;
}

/* Header */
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

/* Buttons */
.btn {
	display: inline-block;
	padding: 11px 18px;
	background: #2563eb;
	color: white;
	text-decoration: none;
	border-radius: 6px;
	font-size: 14px;
	font-weight: bold;
	transition: background 0.2s ease;
}

.btn:hover {
	background: #1d4ed8;
}

/* Error */
.error-message {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
	padding: 12px 16px;
	border-radius: 6px;
	margin-bottom: 20px;
	font-size: 14px;
}

/* Card */
.card {
	background: white;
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
	border-collapse: collapse;
	min-width: 1200px;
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
	vertical-align: middle;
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

.status-paid {
	background: #dbeafe;
	color: #1e40af;
}

.status-verified {
	background: #dcfce7;
	color: #166534;
}

.status-pending {
	background: #fef3c7;
	color: #92400e;
}

.status-failed {
	background: #fee2e2;
	color: #991b1b;
}

/* Action Button */
.verify-btn {
	border: none;
	background: #16a34a;
	color: white;
	padding: 8px 13px;
	border-radius: 5px;
	cursor: pointer;
	font-size: 12px;
	font-weight: bold;
	transition: background 0.2s ease;
}

.verify-btn:hover {
	background: #15803d;
}

.verified-text {
	color: #166534;
	font-weight: bold;
}

.pending-text {
	color: #92400e;
	font-size: 13px;
}

/* Empty Table */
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
		gap: 15px;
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

			<h1>Payment Management</h1>

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="btn"> ← Back to Dashboard </a>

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

							<th>Payment ID</th>
							<th>Payment Code</th>
							<th>Shipment ID</th>
							<th>Customer ID</th>
							<th>Amount</th>
							<th>Payment Method</th>
							<th>Transaction Reference</th>
							<th>Status</th>
							<th>Payment Date</th>
							<th>Verified Date</th>
							<th>Action</th>

						</tr>

					</thead>

					<tbody>

						<c:choose>

							<c:when test="${not empty paymentList}">

								<c:forEach var="payment" items="${paymentList}">

									<tr>

										<!-- Payment ID -->

										<td>${payment.paymentId}</td>


										<!-- Payment Code -->

										<td class="payment-code">${payment.paymentCode}</td>


										<!-- Shipment ID -->

										<td>${payment.shipmentId}</td>


										<!-- Customer ID -->

										<td>${payment.customerId}</td>


										<!-- Amount -->

										<td class="amount">${payment.amount}</td>


										<!-- Payment Method -->

										<td>${payment.paymentMethod}</td>


										<!-- Transaction Reference -->

										<td>${payment.transactionReference}</td>


										<!-- Status -->

										<td><c:choose>

												<c:when test="${payment.status == 'PAID'}">

													<span class="status status-paid"> ${payment.status}
													</span>

												</c:when>

												<c:when test="${payment.status == 'VERIFIED'}">

													<span class="status status-verified">
														${payment.status} </span>

												</c:when>

												<c:when test="${payment.status == 'PENDING'}">

													<span class="status status-pending">
														${payment.status} </span>

												</c:when>

												<c:when test="${payment.status == 'FAILED'}">

													<span class="status status-failed">
														${payment.status} </span>

												</c:when>

												<c:otherwise>

													<span class="status"> ${payment.status} </span>

												</c:otherwise>

											</c:choose></td>


										<!-- Payment Date -->

										<td>${payment.paymentDate}</td>


										<!-- Verified Date -->

										<td>${payment.verifiedDate}</td>


										<!-- Action -->

										<td><c:choose>

												<c:when test="${payment.status == 'PAID'}">

													<form method="post"
														action="${pageContext.request.contextPath}/admin/payment/verify">

														<input type="hidden" name="paymentId"
															value="${payment.paymentId}">

														<button type="submit" class="verify-btn"
															onclick="return confirm('Are you sure you want to verify this payment?');">

															✓ Verify Payment</button>

													</form>

												</c:when>


												<c:when test="${payment.status == 'VERIFIED'}">

													<span class="verified-text"> ✓ Verified </span>

												</c:when>


												<c:when test="${payment.status == 'PENDING'}">

													<span class="pending-text"> Waiting for customer
														payment </span>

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

									<td colspan="11" class="empty-message">No payments found.

									</td>

								</tr>

							</c:otherwise>

						</c:choose>

					</tbody>

				</table>

			</div>

		</div>


		<!-- Footer -->

		<div class="footer">

			<a href="${pageContext.request.contextPath}/admin/dashboard"
				class="btn"> ← Back to Dashboard </a>

		</div>

	</div>

</body>

</html>