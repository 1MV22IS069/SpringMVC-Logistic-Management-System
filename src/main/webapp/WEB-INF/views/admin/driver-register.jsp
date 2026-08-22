<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Register Driver - Logistics Management</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background-color: #f4f6f8;
	color: #1f2937;
}

.header {
	background-color: #1f2937;
	color: white;
	padding: 20px 40px;
}

.header h1 {
	margin: 0;
	font-size: 24px;
}

.header p {
	margin: 6px 0 0;
	color: #d1d5db;
}

.container {
	max-width: 650px;
	margin: 50px auto;
	padding: 0 20px;
}

.card {
	background-color: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.card h2 {
	margin-top: 0;
	margin-bottom: 8px;
	color: #1f2937;
}

.subtitle {
	color: #6b7280;
	margin-bottom: 30px;
}

.form-group {
	margin-bottom: 20px;
}

.form-group label {
	display: block;
	margin-bottom: 7px;
	font-weight: bold;
	color: #374151;
}

.form-group input {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 14px;
	outline: none;
	transition: border-color 0.2s, box-shadow 0.2s;
}

.form-group input:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

.button-container {
	margin-top: 30px;
}

.btn {
	width: 100%;
	padding: 13px;
	border: none;
	border-radius: 6px;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
}

.btn-primary {
	background-color: #2563eb;
	color: white;
}

.btn-primary:hover {
	background-color: #1d4ed8;
}

.back-link {
	display: block;
	text-align: center;
	margin-top: 20px;
	color: #2563eb;
	text-decoration: none;
	font-weight: bold;
}

.back-link:hover {
	text-decoration: underline;
}

.required {
	color: #dc2626;
}

.error-message {
	background-color: #fee2e2;
	color: #b91c1c;
	border: 1px solid #fecaca;
	padding: 12px 15px;
	border-radius: 6px;
	margin-bottom: 20px;
	font-size: 14px;
	font-weight: bold;
}
.field-error {
    display: block;
    margin-top: 5px;
    color: #dc2626;
    font-size: 12px;
}

.invalid {
    border-color: #dc2626 !important;
    background-color: #fef2f2;
}

button:disabled {
    background-color: #9ca3af;
    cursor: not-allowed;
    opacity: 0.7;
}
</style>

</head>

<body>

	<!-- Header -->

	<div class="header">

		<h1>Logistics Management System</h1>

		<p>Driver Management</p>

	</div>


	<!-- Main Content -->

	<div class="container">

		<div class="card">

			<h2>Register New Driver</h2>

			<p class="subtitle">Create a driver account and add their details
				to the system.</p>
			<%
			if (request.getAttribute("error") != null) {
			%>

			<div class="error-message">
				<%=request.getAttribute("error")%>
			</div>

			<%
			}
			%>

			<form id="driverForm"
				action="${pageContext.request.contextPath}/admin/driver/register"
				method="post">

				<div class="form-group">
					<label for="username">Username *</label> <input type="text"
						id="username" name="username" required> <small
						class="field-error" id="usernameError"></small>
				</div>

				<div class="form-group">
					<label for="password">Password *</label> <input type="password"
						id="password" name="password" required> <small
						class="field-error" id="passwordError"></small>
				</div>

				<div class="form-group">
					<label for="driverName">Driver Name *</label> <input type="text"
						id="driverName" name="driverName" required> <small
						class="field-error" id="driverNameError"></small>
				</div>

				<div class="form-group">
					<label for="phone">Phone *</label> <input type="tel" id="phone"
						name="phone" required> <small class="field-error"
						id="phoneError"></small>
				</div>

				<div class="form-group">
					<label for="licenseNumber">License Number *</label> <input
						type="text" id="licenseNumber" name="licenseNumber" required>
					<small class="field-error" id="licenseNumberError"></small>
				</div>

				<div class="form-group">
					<label for="licenseIssueDate">License Issue Date *</label> <input
						type="date" id="licenseIssueDate" name="licenseIssueDate" required>
					<small class="field-error" id="licenseIssueDateError"></small>
				</div>

				<div class="form-group">
					<label for="licenseExpiryDate">License Expiry Date *</label> <input
						type="date" id="licenseExpiryDate" name="licenseExpiryDate"
						required> <small class="field-error"
						id="licenseExpiryDateError"></small>
				</div>

				<button type="submit" id="registerButton" class="btn btn-primary"
					disabled>Register Driver</button>
			</form>


			<!-- Back -->

			<a class="back-link"
				href="${pageContext.request.contextPath}/admin/driver/list"> ←
				Back to Driver List </a>

		</div>

	</div>

	<script>
		const form = document.getElementById("driverForm");
		const submitButton = document.getElementById("registerButton");

		const username = document.getElementById("username");
		const password = document.getElementById("password");
		const driverName = document.getElementById("driverName");
		const phone = document.getElementById("phone");
		const licenseNumber = document.getElementById("licenseNumber");
		const licenseIssueDate = document.getElementById("licenseIssueDate");
		const licenseExpiryDate = document.getElementById("licenseExpiryDate");

		function setError(field, message) {

			const errorElement = document.getElementById(field.id + "Error");

			if (errorElement) {
				errorElement.textContent = message;
			}

			field.classList.add("invalid");
		}

		function clearError(field) {

			const errorElement = document.getElementById(field.id + "Error");

			if (errorElement) {
				errorElement.textContent = "";
			}

			field.classList.remove("invalid");
		}

		function validateUsername() {

			const value = username.value.trim();

			if (value === "") {
				setError(username, "Username is required");
				return false;
			}

			clearError(username);
			return true;
		}

		function validatePassword() {

			const value = password.value;

			const passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$/;

			if (value === "") {
				setError(password, "Password is required");
				return false;
			}

			if (!passwordRegex.test(value)) {
				setError(
						password,
						"Password must contain uppercase, lowercase, number, special character and be at least 8 characters");
				return false;
			}

			clearError(password);
			return true;
		}

		function validateDriverName() {

			const value = driverName.value.trim();

			const nameRegex = /^[A-Za-z]+(?:[ '-][A-Za-z]+)*$/;

			if (value === "") {
				setError(driverName, "Driver name is required");
				return false;
			}

			if (!nameRegex.test(value)) {
				setError(driverName,
						"Name must contain only valid alphabets and spaces");
				return false;
			}

			clearError(driverName);
			return true;
		}

		function validatePhone() {

			const value = phone.value.trim();

			const phoneRegex = /^[0-9]{10}$/;

			if (value === "") {
				setError(phone, "Phone number is required");
				return false;
			}

			if (!phoneRegex.test(value)) {
				setError(phone, "Phone number must contain exactly 10 digits");
				return false;
			}

			clearError(phone);
			return true;
		}

		function validateLicenseNumber() {

			const value = licenseNumber.value.trim();

			const licenseRegex = /^[A-Z0-9-]{5,20}$/;

			if (value === "") {
				setError(licenseNumber, "License number is required");
				return false;
			}

			if (!licenseRegex.test(value.toUpperCase())) {
				setError(licenseNumber, "Invalid license number format");
				return false;
			}

			clearError(licenseNumber);
			return true;
		}

		function validateLicenseDates() {

			let valid = true;

			const issueValue = licenseIssueDate.value;
			const expiryValue = licenseExpiryDate.value;

			const today = new Date();

			today.setHours(0, 0, 0, 0);

			if (issueValue === "") {

				setError(licenseIssueDate, "License issue date is required");

				valid = false;

			} else {

				const issueDate = new Date(issueValue);

				if (issueDate >= today) {

					setError(licenseIssueDate,
							"Issue date must be before today");

					valid = false;

				} else {

					clearError(licenseIssueDate);
				}
			}

			if (expiryValue === "") {

				setError(licenseExpiryDate, "License expiry date is required");

				valid = false;

			} else {

				const expiryDate = new Date(expiryValue);

				if (expiryDate <= today) {

					setError(licenseExpiryDate,
							"Expiry date must be after today");

					valid = false;

				} else {

					clearError(licenseExpiryDate);
				}
			}

			if (issueValue !== "" && expiryValue !== "") {

				const issueDate = new Date(issueValue);

				const expiryDate = new Date(expiryValue);

				if (expiryDate <= issueDate) {

					setError(licenseExpiryDate,
							"Expiry date must be after issue date");

					valid = false;
				}
			}

			return valid;
		}

		function validateForm() {

			const validUsername = validateUsername();

			const validPassword = validatePassword();

			const validDriverName = validateDriverName();

			const validPhone = validatePhone();

			const validLicense = validateLicenseNumber();

			const validDates = validateLicenseDates();

			return validUsername && validPassword && validDriverName
					&& validPhone && validLicense && validDates;
		}

		function updateSubmitButton() {

			submitButton.disabled = !validateForm();
		}

		/*
		 * Validate whenever user changes a field
		 */
		username.addEventListener("input", updateSubmitButton);
		password.addEventListener("input", updateSubmitButton);
		driverName.addEventListener("input", updateSubmitButton);
		phone.addEventListener("input", updateSubmitButton);
		licenseNumber.addEventListener("input", updateSubmitButton);

		licenseIssueDate.addEventListener("change", updateSubmitButton);

		licenseExpiryDate.addEventListener("change", updateSubmitButton);

		/*
		 * Validate one final time before submitting
		 */
		form.addEventListener("submit", function(event) {

			if (!validateForm()) {

				event.preventDefault();

				submitButton.disabled = true;

				return;
			}

			submitButton.disabled = true;
		});
	</script>

</body>

</html>