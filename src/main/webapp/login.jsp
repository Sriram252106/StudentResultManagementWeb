<!DOCTYPE html>
<html>

<head>
<meta charset="UTF-8">
<title>Login</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<div class="container">

<h1>Student Result Management</h1>

<h2>Admin Login</h2>

<form action="LoginServlet" method="post">

<input type="text"
name="username"
placeholder="Username"
required>

<br><br>

<input type="password"
name="password"
placeholder="Password"
required>

<br><br>

<button type="submit">
Login
</button>

</form>

</div>

</body>
</html>