<%
response.setHeader(
"Cache-Control",
"no-cache,no-store,must-revalidate");

if(session.getAttribute("user")==null){

response.sendRedirect(
"login.jsp");

}
%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Student Result Management</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<div class="container">

<h1>
Student Result <br>
Management System
</h1>

<br>

<a href="addStudent.jsp">
<button>Add Student</button>
</a>

<a href="result.jsp">
<button>View Students</button>
</a>

<br><br>

<a href="search.jsp">
<button>Search Student</button>
</a>

<a href="update.jsp">
<button>Update Student</button>
</a>

<br><br>

<a href="delete.jsp">
<button>Delete Student</button>
</a>

<br><br>

<a href="LogoutServlet">
<button>Logout</button>
</a>
</div>

</body>
</html>