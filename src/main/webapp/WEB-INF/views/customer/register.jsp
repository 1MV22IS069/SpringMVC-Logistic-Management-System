<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Registration</title>

<style>
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	min-height: 100vh;
	background: linear-gradient(135deg, #2563eb, #1e3a8a);
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 30px 15px;
}

.register-container {
	width: 100%;
	max-width: 520px;
}

.register-card {
	background: #ffffff;
	border-radius: 16px;
	padding: 35px 40px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.20);
}

.header {
	text-align: center;
	margin-bottom: 30px;
}

.header-icon {
	width: 60px;
	height: 60px;
	margin: 0 auto 15px;
	border-radius: 50%;
	background: #eff6ff;
	color: #2563eb;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 28px;
}

.header h2 {
	color: #1f2937;
	font-size: 28px;
	margin-bottom: 8px;
}

.header p {
	color: #6b7280;
	font-size: 14px;
}

.error {
	background: #fef2f2;
	border: 1px solid #fecaca;
	color: #b91c1c;
	padding: 12px 15px;
	border-radius: 8px;
	margin-bottom: 20px;
	font-size: 14px;
}

.form-group {
	margin-bottom: 18px;
}

.form-group label {
	display: block;
	margin-bottom: 7px;
	color: #374151;
	font-size: 14px;
	font-weight: 600;
}

.required {
	color: #dc2626;
}

input, textarea {
	width: 100%;
	padding: 12px 14px;
	border: 1px solid #d1d5db;
	border-radius: 8px;
	font-size: 15px;
	color: #111827;
	background: #ffffff;
	transition: 0.2s ease;
}

input:focus, textarea:focus {
	outline: none;
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

input::placeholder, textarea::placeholder {
	color: #9ca3af;
}

textarea {
	resize: vertical;
	min-height: 90px;
}

.password-requirements {
	margin-top: 7px;
	padding: 10px 12px;
	background: #f9fafb;
	border-radius: 7px;
	color: #6b7280;
	font-size: 12px;
	line-height: 1.6;
}

.password-requirements strong {
	color: #374151;
}

.register-btn {
	width: 100%;
	border: none;
	border-radius: 8px;
	padding: 13px;
	margin-top: 5px;
	background: #2563eb;
	color: white;
	font-size: 15px;
	font-weight: 600;
	cursor: pointer;
	transition: 0.2s ease;
}

.register-btn:hover {
	background: #1d4ed8;
	transform: translateY(-1px);
}

.login-link {
	text-align: center;
	margin-top: 22px;
	color: #6b7280;
	font-size: 14px;
}

.login-link a {
	color: #2563eb;
	text-decoration: none;
	font-weight: 600;
}

.login-link a:hover {
	text-decoration: underline;
}

.footer-note {
	text-align: center;
	margin-top: 18px;
	color: #9ca3af;
	font-size: 12px;
}

@media ( max-width : 600px) {
	.register-card {
		padding: 28px 22px;
	}
	.header h2 {
		font-size: 24px;
	}
}
</style>

</head>

<body>

	<div class="register-container">

		<div class="register-card">

			<!-- Header -->
			<div class="header">

				<div class="header-icon">👤</div>

				<h2>Create Account</h2>

				<p>Register as a customer to manage your shipments</p>

			</div>


			<!-- Error Message -->
			<%
			String error = (String) request.getAttribute("error");

			if (error != null && !error.trim().isEmpty()) {
			%>

			<c:if test="${not empty error}">
				<div class="error-message">${error}</div>
			</c:if>

			<%
			}
			%>


			<!-- Registration Form -->
			<form action="${pageContext.request.contextPath}/register"
				method="post">

				<!-- Username -->
				<div class="form-group">

					<label for="username"> Username <span class="required">*</span>
					</label> <input type="text" id="username" name="username"
						placeholder="Enter your username" required>

				</div>


				<!-- Password -->
				<div class="form-group">

					<label for="password"> Password <span class="required">*</span>
					</label> <input type="password" id="password" name="password"
						placeholder="Enter your password" minlength="8" required>

					<div class="password-requirements">

						<strong>Password must contain:</strong><br> • Minimum 8
						characters<br> • At least one uppercase letter (A-Z)<br>
						• At least one lowercase letter (a-z)<br> • At least one
						number (0-9)<br> • At least one special character (!@#$%^&*)

					</div>

				</div>


				<!-- Full Name -->
				<div class="form-group">

					<label for="fullName"> Full Name <span class="required">*</span>
					</label> <input type="text" id="fullName" name="fullName"
						placeholder="Enter your full name" required>

				</div>


				<!-- Email -->
				<div class="form-group">

					<label for="email"> Email <span class="required">*</span>
					</label> <input type="email" id="email" name="email"
						placeholder="example@email.com" required>

				</div>


				<!-- Phone -->
				<div class="form-group">

					<label for="phone"> Phone <span class="required">*</span>
					</label> <input type="text" id="phone" name="phone"
						placeholder="Enter 10-digit phone number" maxlength="10"
						pattern="[0-9]{10}" required>

				</div>


				<!-- Address -->
				<div class="form-group">

					<label for="address"> Address </label>

					<textarea id="address" name="address"
						placeholder="Enter your address"></textarea>

				</div>


				<!-- Submit -->
				<button type="submit" class="register-btn">Create Account</button>

			</form>


			<!-- Login -->
			<div class="login-link">

				Already have an account? <a
					href="${pageContext.request.contextPath}/login"> Login here </a>

			</div>


			<div class="footer-note">Logistics Management System</div>

		</div>

	</div>

</body>

</html>