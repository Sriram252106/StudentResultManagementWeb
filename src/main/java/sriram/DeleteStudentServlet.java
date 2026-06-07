package sriram;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteStudentServlet")

public class DeleteStudentServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        String rollno =
                request.getParameter("rollno");

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                    "DELETE FROM student WHERE rollno=?");

            ps.setString(1, rollno);

            ps.executeUpdate();

            response.sendRedirect(
                    "result.jsp");

        }
        catch(Exception e){

            System.out.println(e);

        }
    }
}