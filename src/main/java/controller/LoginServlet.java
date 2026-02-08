package controller;
import dao.UserDAO;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class LoginServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	    String email = req.getParameter("email");
	    String password = req.getParameter("password");
	    
	    System.out.println("DEBUG: Login attempt for " + email);

	    if (UserDAO.login(email, password)) {
	        System.out.println("DEBUG: Login Successful. Redirecting...");
	        HttpSession session = req.getSession();
	        session.setAttribute("user", email); 
	        res.sendRedirect("products"); 
	    } else {
	        System.out.println("DEBUG: Login Failed. Forwarding to login.jsp with error.");
	        req.setAttribute("error", "Invalid Email or Password. Please try again.");
	        req.getRequestDispatcher("login.jsp").forward(req, res);
	    }
	}
}