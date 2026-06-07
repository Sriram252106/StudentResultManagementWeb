package sriram;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SearchStudentServlet")

public class SearchStudentServlet extends HttpServlet {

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
                    "SELECT * FROM student WHERE rollno=?");

            ps.setString(1, rollno);

            ResultSet rs =
                    ps.executeQuery();

            response.setContentType("text/html");

            while(rs.next()) {

                response.getWriter().println(
                "<h2>Student Found</h2>");

                response.getWriter().println(
                "Name : " +
                rs.getString("name")
                + "<br>");

                response.getWriter().println(
                "Department : " +
                rs.getString("department")
                + "<br>");

                response.getWriter().println(
                "Marks : " +
                rs.getInt("marks"));
            }

        } catch(Exception e) {

            System.out.println(e);

        }
    }
}