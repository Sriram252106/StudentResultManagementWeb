package sriram;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateStudentServlet")

public class UpdateStudentServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        String rollno =
                request.getParameter("rollno");

        int marks =
                Integer.parseInt(
                request.getParameter("marks"));

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                    "UPDATE student SET marks=? WHERE rollno=?");

            ps.setInt(1, marks);
            ps.setString(2, rollno);

            ps.executeUpdate();

            response.sendRedirect(
                    "result.jsp");

        } catch(Exception e){

            System.out.println(e);

        }
    }
}