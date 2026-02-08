package controller;

import dao.ProductDAO;
import model.Product;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class SearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String query = req.getParameter("query");
        
        List<Product> filteredProducts;
        if (query == null || query.trim().isEmpty()) {
            filteredProducts = ProductDAO.getAllProducts();
        } else {
            filteredProducts = ProductDAO.searchProducts(query);
        }
        
        // Pass the list and the search term back to the JSP
        req.setAttribute("products", filteredProducts);
        req.setAttribute("searchTerm", query);
        req.getRequestDispatcher("products.jsp").forward(req, res);
    }
}