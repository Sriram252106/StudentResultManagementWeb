
<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Add Student</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<div class="container">

<h1>Add Student</h1>

<form action="AddStudentServlet" method="post">

<input type="text"
name="name"
placeholder="Enter Name"
required>

<br><br>

<input type="text"
name="rollno"
placeholder="Enter Roll Number"
required>

<br><br>

<input type="text"
name="department"
placeholder="Enter Department"
required>

<br><br>

<input type="number"
name="marks"
placeholder="Enter Marks"
required>

<br><br>

<button type="submit">
Add Student
</button>

</form>

</div>

</body>
</html>