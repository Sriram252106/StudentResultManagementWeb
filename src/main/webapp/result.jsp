<%@ page import="java.sql.*" %>
<%@ page import="sriram.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h1>Student List</h1>
<%

Connection con2 = DBConnection.getConnection();

Statement st2 = con2.createStatement();

ResultSet totalRs =
st2.executeQuery(
"SELECT COUNT(*) FROM student");

totalRs.next();

int totalStudents =
totalRs.getInt(1);


ResultSet avgRs =
st2.executeQuery(
"SELECT AVG(marks) FROM student");

avgRs.next();

int avgMarks =
avgRs.getInt(1);


ResultSet topRs =
st2.executeQuery(
"SELECT MAX(marks) FROM student");

topRs.next();

int topScore =
topRs.getInt(1);

%>

<div class="dashboard">

<div class="card">

<h3>Total Students</h3>

<p><%= totalStudents %></p>

</div>

<div class="card">

<h3>Average Marks</h3>

<p><%= avgMarks %></p>

</div>

<div class="card">

<h3>Top Score</h3>

<p><%= topScore %></p>

</div>

</div>

<table border="1" class="studentTable">

<tr>
<th>ID</th>
<th>Name</th>
<th>Roll No</th>
<th>Department</th>
<th>Marks</th>
<th>Grade</th>
</tr>

<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(
"SELECT * FROM student"
);

while(rs.next()){
%>

<tr>

<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("rollno") %></td>
<td><%= rs.getString("department") %></td>
<td><%= rs.getInt("marks") %></td>
<td>

<%

int marks = rs.getInt("marks");

String grade="";

if(marks>=90){

grade="A";

}

else if(marks>=75){

grade="B";

}

else if(marks>=50){

grade="C";

}

else{

grade="Fail";

}

out.print(grade);

%>

</td>

</tr>

<%
}

}catch(Exception e){

out.println(e);

}
%>

</table>

</body>
</html>