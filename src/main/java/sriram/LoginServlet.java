package sriram;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        if(username.equals("admin")
                && password.equals("5roses")) {

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "user",
                    username);

            response.sendRedirect(
                    "index.jsp");
        }
        else {

            response.getWriter().println(
                    "<h2>Invalid Login</h2>");
        }
    }
}