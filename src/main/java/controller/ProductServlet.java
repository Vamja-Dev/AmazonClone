package controller;

import dao.ProductDAO;
import model.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class ProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        // 1. Session Check (Security)
    	// Logic inside doGet
    	HttpSession session = req.getSession(false);
    	if (session == null || session.getAttribute("user") == null) {
    	    System.out.println("DEBUG: Session check failed, redirecting to login.jsp");
    	    res.sendRedirect("login.jsp");
    	    return;
    	}

        // 2. Fetch all products
        List<Product> products = ProductDAO.getAllProducts();

        // 3. Set attribute and forward
        req.setAttribute("products", products);
        req.getRequestDispatcher("products.jsp").forward(req, res);
    }
}