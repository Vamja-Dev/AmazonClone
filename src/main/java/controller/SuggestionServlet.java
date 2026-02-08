package controller;

import dao.ProductDAO;
import model.Product;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.stream.Collectors;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class SuggestionServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String query = req.getParameter("query");
        if (query == null || query.length() < 2) return;

        // Fetch matching products from your existing search method
        List<Product> matches = ProductDAO.searchProducts(query);
        
        // Return only the names, joined by a special character
        String suggestions = matches.stream()
                                    .map(Product::getName)
                                    .limit(5) // Limit to top 5 suggestions
                                    .collect(Collectors.joining("|"));

        res.setContentType("text/plain");
        PrintWriter out = res.getWriter();
        out.print(suggestions);
    }
}