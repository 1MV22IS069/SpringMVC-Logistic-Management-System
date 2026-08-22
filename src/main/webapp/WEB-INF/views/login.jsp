<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <title>Login - Logistics Management</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        .login-container {
            width: 400px;
            margin: 100px auto;
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .message {
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 5px;
        }

        .error {
            background-color: #fee2e2;
            color: #991b1b;
        }

        .success {
            background-color: #dcfce7;
            color: #166534;
        }

        .links {
            text-align: center;
            margin-top: 20px;
        }

    </style>

</head>

<body>

<div class="login-container">

    <h2>Logistics Management System</h2>

    <h3>Login</h3>

    <%
        String error = request.getParameter("error");

        if (error != null) {
    %>

        <div class="message error">
            Invalid username or password.
        </div>

    <%
        }

        String logout = request.getParameter("logout");

        if (logout != null) {
    %>

        <div class="message success">
            You have been logged out successfully.
        </div>

    <%
        }

        String registered = request.getParameter("registered");

        if (registered != null) {
    %>

        <div class="message success">
            Registration successful. Please login.
        </div>

    <%
        }
    %>

    <form action="${pageContext.request.contextPath}/perform-login"
          method="post">

        <div class="form-group">

            <label>Username</label>

            <input type="text"
                   name="username"
                   required>

        </div>

        <div class="form-group">

            <label>Password</label>

            <input type="password"
                   name="password"
                   required>

        </div>

        <input type="hidden"
               name="${_csrf.parameterName}"
               value="${_csrf.token}" />

        <button type="submit">
            Login
        </button>

    </form>

    <div class="links">

        <p>
            Customer?
            <a href="${pageContext.request.contextPath}/register">
                Create an account
            </a>
        </p>

        <p>
            <a href="${pageContext.request.contextPath}/">
                Back to Home
            </a>
        </p>

    </div>

</div>

</body>

</html>