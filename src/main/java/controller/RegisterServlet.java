package controller;

import dao.UserDAO;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        if (UserDAO.register(name, email, password)) {
            res.sendRedirect("login.jsp");
        } else {
            req.setAttribute("error", "Registration failed. Email might already exist.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}