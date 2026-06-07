<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<div class="container">

<h1>Update Student</h1>

<form action="UpdateStudentServlet" method="post">

<input type="text"
name="rollno"
placeholder="Enter Roll Number"
required>

<br><br>

<input type="number"
name="marks"
placeholder="Enter New Marks"
required>

<br><br>

<button type="submit">
Update
</button>

</form>

</div>

</body>
</html>