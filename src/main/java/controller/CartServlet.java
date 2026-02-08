package controller;
import dao.CartDAO;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class CartServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
	    HttpSession session = req.getSession(false);
	    String email = (String) session.getAttribute("user");
	    String productIdStr = req.getParameter("productId");
	    String action = req.getParameter("action");

	    if (email == null) { res.sendRedirect("login.jsp"); return; }

	    if (productIdStr != null) {
	        int productId = Integer.parseInt(productIdStr);
	        if ("add".equals(action)) {
	            CartDAO.addToCart(email, productId);
	            session.setAttribute("message", "Item added to cart!");
	            res.sendRedirect("products");
	            return;
	        } else if ("update".equals(action)) {
	            CartDAO.updateQuantity(email, productId, req.getParameter("change"));
	            res.sendRedirect("cart");
	            return;
	        } else if ("remove".equals(action)) {
	            CartDAO.removeFromCart(email, productId);
	            res.sendRedirect("cart");
	            return;
	        }
	    }
	    res.sendRedirect("products");
	}

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.getRequestDispatcher("cart.jsp").forward(req, res);
    }
}