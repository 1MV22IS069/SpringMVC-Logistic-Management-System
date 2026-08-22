<!DOCTYPE html>
<html>
<head>
<title>Access Denied</title>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: #f4f6f8;
}

.container {
	width: 500px;
	margin: 120px auto;
	padding: 40px;
	text-align: center;
	background: white;
	border-radius: 10px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
}

h1 {
	color: #dc3545;
	font-size: 42px;
}

h2 {
	color: #333;
}

p {
	color: #666;
	font-size: 16px;
}

.btn {
	display: inline-block;
	margin-top: 20px;
	padding: 12px 25px;
	background: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.btn:hover {
	background: #0056b3;
}
</style>
</head>

<body>

	<div class="container">

		<h1>403</h1>

		<h2>Access Denied</h2>

		<p>Sorry, you don't have permission to access this page.</p>

		<a class="btn" href="${pageContext.request.contextPath}/"> Go to
			Home </a>

	</div>

</body>
</html>