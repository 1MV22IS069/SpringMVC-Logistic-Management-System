<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Receive Cargo - Warehouse</title>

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
	max-width: 650px;
	margin: 60px auto;
	padding: 0 20px;
}

.card {
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
}

.card h2 {
	margin-top: 0;
	margin-bottom: 8px;
	font-size: 24px;
}

.description {
	color: #6b7280;
	margin-bottom: 30px;
	font-size: 14px;
}

.form-group {
	margin-bottom: 22px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
	color: #374151;
}

input {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 15px;
	outline: none;
	transition: border-color 0.2s, box-shadow 0.2s;
}

input:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

input::placeholder {
	color: #9ca3af;
}

.submit-btn {
	width: 100%;
	padding: 13px;
	border: none;
	border-radius: 6px;
	background: #2563eb;
	color: white;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
	transition: background 0.2s;
}

.submit-btn:hover {
	background: #1d4ed8;
}

.back-link {
	display: block;
	text-align: center;
	margin-top: 22px;
	color: #2563eb;
	text-decoration: none;
	font-weight: bold;
	font-size: 14px;
}

.back-link:hover {
	text-decoration: underline;
}

.info-box {
	margin-top: 25px;
	padding: 14px;
	background: #eff6ff;
	border-left: 4px solid #2563eb;
	border-radius: 5px;
	color: #1e40af;
	font-size: 13px;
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

.submit-btn:disabled {
	background: #93c5fd;
	cursor: not-allowed;
}

@media ( max-width : 600px) {
	.header {
		padding: 20px;
	}
	.container {
		margin: 30px auto;
	}
	.card {
		padding: 25px 20px;
	}
}
</style>

</head>

<body>

	<div class="header">

		<h1>Logistics Management System</h1>

		<p>Warehouse Management</p>

	</div>


	<div class="container">

		<div class="card">

			<h2>Receive Cargo</h2>

			<p class="description">Record cargo arrival and assign a storage
				location in the warehouse.</p>

			<c:if test="${not empty error}">
				<div class="error-message">${error}</div>
			</c:if>


			<form method="post"
				action="${pageContext.request.contextPath}/admin/warehouse/receive">

				<div class="form-group">
					<label for="cargoId">Cargo ID</label> <input type="number"
						id="cargoId" name="cargoId" placeholder="Enter cargo ID" min="1"
						step="1" required /> <span id="cargoIdError" class="field-error"></span>
				</div>

				<div class="form-group">
					<label for="storageLocation">Storage Location</label> <input
						type="text" id="storageLocation" name="storageLocation"
						placeholder="Example: A-12" required /> <span
						id="storageLocationError" class="field-error"></span>
				</div>

				<button id="submitBtn" type="submit" class="submit-btn" disabled>
					Receive Cargo</button>

			</form>


			<div class="info-box">Please verify the Cargo ID and storage
				location before submitting the warehouse receipt.</div>


			<a class="back-link"
				href="${pageContext.request.contextPath}/admin/warehouse"> ←
				View Warehouse Records </a>

		</div>

	</div>
	<script>
		const form = document.querySelector("form");
		const cargoId = document.getElementById("cargoId");
		const storageLocation = document.getElementById("storageLocation");
		const submitBtn = document.getElementById("submitBtn");

		function validateField(field) {

			const error = document.getElementById(field.id + "Error");
			const value = field.value.trim();

			error.textContent = "";
			field.classList.remove("input-error", "input-success");

			if (field === cargoId) {

				if (value === "") {
					error.textContent = "Cargo ID is required.";
					field.classList.add("input-error");
					return false;
				}

				if (!/^[0-9]+$/.test(value) || Number(value) <= 0) {
					error.textContent = "Cargo ID must be a valid positive number.";
					field.classList.add("input-error");
					return false;
				}
			}

			if (field === storageLocation) {

				if (value === "") {
					error.textContent = "Storage location is required.";
					field.classList.add("input-error");
					return false;
				}

				if (value.length < 2) {
					error.textContent = "Storage location is invalid.";
					field.classList.add("input-error");
					return false;
				}
			}

			field.classList.add("input-success");
			return true;
		}

		function validateForm() {

			const validCargoId = validateField(cargoId);
			const validStorage = validateField(storageLocation);

			const valid = validCargoId && validStorage;

			submitBtn.disabled = !valid;

			return valid;
		}

		[ cargoId, storageLocation ].forEach(function(field) {
			field.addEventListener("input", validateForm);
			field.addEventListener("change", validateForm);
		});

		form.addEventListener("submit", function(event) {

			if (!validateForm()) {
				event.preventDefault();
			}
		});

		validateForm();
	</script>

</body>

</html>