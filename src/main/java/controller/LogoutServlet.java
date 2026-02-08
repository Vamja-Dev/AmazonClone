package controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // Fetch the session but don't create a new one if it doesn't exist
        HttpSession session = req.getSession(false);
        
        if (session != null) {
            // This clears all data (user email, cart messages) from the session
            session.invalidate(); 
        }
        
        // Redirect the user back to the login page
        res.sendRedirect("login.jsp");
    }
}