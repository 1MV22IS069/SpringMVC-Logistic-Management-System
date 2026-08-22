<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Request Transportation</title>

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
	padding: 40px 20px;
}

.container {
	max-width: 750px;
	margin: 0 auto;
}

/* Header */
.page-header {
	margin-bottom: 25px;
}

.page-header h1 {
	color: #1f2937;
	font-size: 30px;
	margin-bottom: 8px;
}

.page-header p {
	color: #6b7280;
	font-size: 14px;
}

/* Card */
.card {
	background: white;
	border-radius: 12px;
	padding: 30px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

/* Form */
.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	margin-bottom: 7px;
	color: #374151;
	font-size: 14px;
	font-weight: bold;
}

.required {
	color: #dc2626;
}

input, select, textarea {
	width: 100%;
	padding: 11px 13px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 14px;
	color: #374151;
	background: #fff;
	outline: none;
	transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

input:focus, select:focus, textarea:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

textarea {
	min-height: 100px;
	resize: vertical;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

/* Buttons */
.form-actions {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 15px;
	margin-top: 30px;
	padding-top: 20px;
	border-top: 1px solid #e5e7eb;
}

.btn {
	display: inline-block;
	padding: 11px 18px;
	border-radius: 6px;
	font-size: 14px;
	font-weight: bold;
	text-decoration: none;
	cursor: pointer;
	transition: background 0.2s ease;
}

.btn-primary {
	border: none;
	background: #2563eb;
	color: white;
}

.btn-primary:hover {
	background: #1d4ed8;
}

.btn-secondary {
	background: #f3f4f6;
	color: #374151;
	border: 1px solid #d1d5db;
}

.btn-secondary:hover {
	background: #e5e7eb;
}

/* Error */
.error-message {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
	padding: 12px 15px;
	border-radius: 6px;
	margin-bottom: 20px;
	font-size: 14px;
}

/* Help text */
.help-text {
	margin-top: 5px;
	color: #9ca3af;
	font-size: 12px;
}

.field-error {
	display: block;
	margin-top: 5px;
	color: #dc2626;
	font-size: 12px;
}

.input-error {
	border-color: #dc2626 !important;
}

.input-success {
	border-color: #16a34a !important;
}

.btn-primary:disabled {
	background: #93c5fd;
	cursor: not-allowed;
}

/* Responsive */
@media ( max-width : 600px) {
	body {
		padding: 25px 15px;
	}
	.page-header h1 {
		font-size: 24px;
	}
	.card {
		padding: 20px;
	}
	.form-row {
		grid-template-columns: 1fr;
		gap: 0;
	}
	.form-actions {
		flex-direction: column-reverse;
		align-items: stretch;
	}
	.btn {
		text-align: center;
		width: 100%;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Page Header -->

		<div class="page-header">

			<h1>Request Transportation</h1>

			<p>Provide your cargo details to create a transportation request.
			</p>

		</div>


		<!-- Form Card -->

		<div class="card">

			<!-- Error Message -->

			<c:if test="${not empty error}">
				<div class="error-message">${error}</div>
			</c:if>


			<form id="cargoForm"
				action="${pageContext.request.contextPath}/customer/cargo"
				method="post" onsubmit="return validateCargoForm()">


				<!-- Description -->

				<div class="form-group">

					<label for="description"> Description <span
						class="required">*</span>
					</label> <input type="text" id="description" name="description"
						placeholder="Enter cargo description" required>

				</div>


				<!-- Cargo Type -->

				<div class="form-group">

					<label for="cargoType"> Cargo Type </label> <input type="text"
						id="cargoType" name="cargoType"
						placeholder="e.g. Electronics, Furniture, Food">

				</div>


				<!-- Weight and Quantity -->

				<div class="form-row">

					<div class="form-group">
						<label for="weight"> Weight (kg) <span class="required">*</span>
						</label> <input type="number" id="weight" name="weight" step="0.01"
							min="0.01" max="100000" placeholder="Enter weight"> <span
							id="weightError" class="field-error"></span>
					</div>

					<div class="form-group">
						<label for="quantity"> Quantity <span class="required">*</span>
						</label> <input type="number" id="quantity" name="quantity" min="1"
							max="10000" step="1" placeholder="Enter quantity"> <span
							id="quantityError" class="field-error"></span>
					</div>

				</div>


				<!-- Source -->

				<div class="form-group">

					<label for="source"> Source <span class="required">*</span>
					</label> <input type="text" id="source" name="source"
						placeholder="Enter pickup location" required>

				</div>


				<!-- Destination -->

				<div class="form-group">

					<label for="destination"> Destination <span
						class="required">*</span>
					</label> <input type="text" id="destination" name="destination"
						placeholder="Enter delivery location" required>

				</div>


				<!-- Form Actions -->

				<div class="form-actions">

					<a href="${pageContext.request.contextPath}/customer/home"
						class="btn btn-secondary"> ← Back to Dashboard </a>

					<button id="submitBtn" type="submit" class="btn btn-primary"
						disabled>Request Transportation</button>

				</div>

			</form>

		</div>

	</div>
	<script>
		const form = document.getElementById("cargoForm");
		const description = document.getElementById("description");
		const source = document.getElementById("source");
		const destination = document.getElementById("destination");
		const weight = document.getElementById("weight");
		const quantity = document.getElementById("quantity");
		const submitBtn = document.getElementById("submitBtn");

		function validateField(field) {
			const value = field.value.trim();

			field.classList.remove("input-error", "input-success");

			if (field === description) {
				if (value === "") {
					field.classList.add("input-error");
					return false;
				}
			}

			if (field === source) {
				if (value === "") {
					field.classList.add("input-error");
					return false;
				}
			}

			if (field === destination) {
				if (value === "") {
					field.classList.add("input-error");
					return false;
				}
			}

			if (field === weight) {

				const error = document.getElementById("weightError");
				const num = parseFloat(value);

				error.textContent = "";

				if (value === "") {
					error.textContent = "Weight is required.";
					field.classList.add("input-error");
					return false;
				}

				if (isNaN(num)) {
					error.textContent = "Weight must be a valid number.";
					field.classList.add("input-error");
					return false;
				}

				if (num < 0.01) {
					error.textContent = "Weight must be at least 0.01 kg.";
					field.classList.add("input-error");
					return false;
				}

				if (num > 100000) {
					error.textContent = "Weight cannot exceed 100000 kg.";
					field.classList.add("input-error");
					return false;
				}
			}

			if (field === quantity) {

				const error = document.getElementById("quantityError");
				const num = Number(value);

				error.textContent = "";

				if (value === "") {
					error.textContent = "Quantity is required.";
					field.classList.add("input-error");
					return false;
				}

				if (!Number.isInteger(num)) {
					error.textContent = "Quantity must be a whole number.";
					field.classList.add("input-error");
					return false;
				}

				if (num < 1) {
					error.textContent = "Quantity must be at least 1.";
					field.classList.add("input-error");
					return false;
				}

				if (num > 10000) {
					error.textContent = "Quantity cannot exceed 10000.";
					field.classList.add("input-error");
					return false;
				}
			}

			field.classList.add("input-success");
			return true;
		}

		function validateCargoForm() {
			const valid = validateField(description) && validateField(source)
					&& validateField(destination) && validateField(weight)
					&& validateField(quantity);

			submitBtn.disabled = !valid;

			return valid;
		}

		[ description, source, destination, weight, quantity ]
				.forEach(function(field) {
					field.addEventListener("input", validateCargoForm);
					field.addEventListener("change", validateCargoForm);
				});

		form.addEventListener("submit", function(event) {
			if (!validateCargoForm()) {
				event.preventDefault();
			}
		});

		validateCargoForm();
	</script>

</body>

</html>