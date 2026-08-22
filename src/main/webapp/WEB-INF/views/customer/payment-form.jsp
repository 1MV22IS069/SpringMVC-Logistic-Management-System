<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Make Payment</title>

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
	min-height: 100vh;
	padding: 40px 20px;
}

.container {
	max-width: 700px;
	margin: 0 auto;
}

/* Header */
.page-header {
	margin-bottom: 25px;
}

.page-header h1 {
	font-size: 30px;
	color: #111827;
	margin-bottom: 7px;
}

.page-header p {
	color: #6b7280;
	font-size: 14px;
}

/* Card */
.card {
	background: #ffffff;
	border-radius: 12px;
	padding: 28px;
	margin-bottom: 20px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.card-title {
	font-size: 18px;
	font-weight: 700;
	margin-bottom: 20px;
	color: #111827;
}

/* Error */
.error-message {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
	padding: 12px 15px;
	border-radius: 7px;
	margin-bottom: 20px;
	font-size: 14px;
}

/* Payment Details */
.details-table {
	width: 100%;
	border-collapse: collapse;
}

.details-table tr {
	border-bottom: 1px solid #e5e7eb;
}

.details-table tr:last-child {
	border-bottom: none;
}

.details-table th {
	width: 42%;
	text-align: left;
	padding: 14px 8px;
	color: #6b7280;
	font-size: 14px;
	font-weight: 600;
}

.details-table td {
	padding: 14px 8px;
	color: #111827;
	font-size: 14px;
	font-weight: 500;
}

.payment-code {
	color: #2563eb !important;
	font-weight: 700 !important;
}

.amount {
	color: #15803d !important;
	font-size: 17px !important;
	font-weight: 700 !important;
}

/* Status */
.status {
	display: inline-block;
	padding: 5px 11px;
	border-radius: 20px;
	background: #fef3c7;
	color: #92400e;
	font-size: 12px;
	font-weight: 700;
}

/* Form */
.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	margin-bottom: 8px;
	color: #374151;
	font-size: 14px;
	font-weight: 600;
}

select, input[type="text"] {
	width: 100%;
	padding: 12px 13px;
	border: 1px solid #d1d5db;
	border-radius: 7px;
	background: #ffffff;
	color: #111827;
	font-size: 14px;
	outline: none;
	transition: border-color 0.2s, box-shadow 0.2s;
}

select:focus, input[type="text"]:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

input::placeholder {
	color: #9ca3af;
}

/* Submit Button */
.btn-submit {
	width: 100%;
	border: none;
	padding: 13px 20px;
	border-radius: 7px;
	background: #2563eb;
	color: white;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: background 0.2s ease;
}

.btn-submit:hover {
	background: #1d4ed8;
}

/* Back Button */
.back-section {
	text-align: center;
}

.back-link {
	display: inline-block;
	padding: 10px 18px;
	background: #374151;
	color: white;
	text-decoration: none;
	border-radius: 7px;
	font-size: 14px;
	font-weight: 600;
	transition: background 0.2s ease;
}

.back-link:hover {
	background: #1f2937;
}

/* Responsive */
@media ( max-width : 600px) {
	body {
		padding: 20px 12px;
	}
	.card {
		padding: 20px;
	}
	.page-header h1 {
		font-size: 25px;
	}
	.details-table th {
		width: 45%;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Page Header -->
		<div class="page-header">

			<h1>Make Payment</h1>

			<p>Complete the payment details for your shipment.</p>

		</div>


		<!-- Error Message -->
		<c:if test="${not empty error}">
			<div class="error-message">${error}</div>
		</c:if>


		<!-- Payment Information -->
		<div class="card">

			<div class="card-title">Payment Details</div>

			<table class="details-table">

				<tr>

					<th>Payment Code</th>

					<td class="payment-code">${payment.paymentCode}</td>

				</tr>

				<tr>

					<th>Shipment ID</th>

					<td>${payment.shipmentId}</td>

				</tr>

				<tr>

					<th>Amount</th>

					<td class="amount">${payment.amount}</td>

				</tr>

				<tr>

					<th>Status</th>

					<td><span class="status"> ${payment.status} </span></td>

				</tr>

			</table>

		</div>


		<!-- Payment Form -->
		<div class="card">

			<div class="card-title">Payment Information</div>

			<form method="post"
				action="${pageContext.request.contextPath}/customer/payment/pay">

				<input type="hidden" name="paymentId" value="${payment.paymentId}">


				<!-- Payment Method -->
				<div class="form-group">

					<label for="paymentMethod"> Payment Method </label> <select
						id="paymentMethod" name="paymentMethod" required>

						<option value="">-- Select Payment Method --</option>

						<option value="UPI">UPI</option>

						<option value="CARD">Card</option>

						<option value="NET_BANKING">Net Banking</option>

						<option value="BANK_TRANSFER">Bank Transfer</option>

						<option value="CASH">Cash</option>

					</select>

				</div>


				<!-- Transaction Reference -->
				<div class="form-group">

					<label for="transactionReference"> Transaction Reference </label> <input
						type="text" id="transactionReference" name="transactionReference"
						placeholder="Enter transaction reference" required>

				</div>


				<!-- Submit -->
				<button type="submit" class="btn-submit">Submit Payment</button>

			</form>

		</div>


		<!-- Back -->
		<div class="back-section">

			<a href="${pageContext.request.contextPath}/customer/payment"
				class="back-link"> ← Back to Payments </a>

		</div>

	</div>

</body>

</html>