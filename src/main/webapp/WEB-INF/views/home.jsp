<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

    <title>Logistics Management System</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 500px;
            margin: 100px auto;
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h1 {
            color: #1f2937;
        }

        p {
            color: #6b7280;
        }

        .button {
            display: block;
            padding: 14px;
            margin: 15px 0;
            text-decoration: none;
            border-radius: 6px;
            color: white;
            font-weight: bold;
        }

        .login {
            background-color: #2563eb;
        }

        .register {
            background-color: #16a34a;
        }

        .button:hover {
            opacity: 0.9;
        }

    </style>

</head>

<body>

<div class="container">

    <h1>Logistics Management System</h1>

    <p>
        Manage shipments, payments, drivers, vehicles and invoices.
    </p>

    <hr>

    <a class="button login"
       href="${pageContext.request.contextPath}/login">
        Login
    </a>

    <a class="button register"
       href="${pageContext.request.contextPath}/register">
        Customer Registration
    </a>

</div>

</body>
</html>