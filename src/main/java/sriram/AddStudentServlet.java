package sriram;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddStudentServlet")

public class AddStudentServlet extends HttpServlet{

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException{

        String name=
                request.getParameter("name");

        String rollno=
                request.getParameter("rollno");

        String department=
                request.getParameter("department");

        int marks=
                Integer.parseInt(
                request.getParameter("marks"));

        Student s=
                new Student(
                        name,
                        rollno,
                        department,
                        marks);

        StudentDAO dao=
                new StudentDAO();

        dao.addStudent(s);

        response.sendRedirect(
                "index.jsp");
    }
}