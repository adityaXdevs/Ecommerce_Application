package shoppingAppellation;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/purchase")
public class PurchaseServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String productId = request.getParameter("productId");
        String productName = request.getParameter("productName");
        String price = request.getParameter("price");

        if (productId == null || productName == null || price == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid input");
            return;
        }

        try (PrintWriter out = response.getWriter()) {
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>Purchase Confirmation</title></head><body>");
            out.println("<h1>Purchase Confirmation</h1>");
            out.println("<p>You purchased: <strong>" + productName + "</strong></p>");
            out.println("<p>Product ID: " + productId + "</p>");
            out.println("<p>Price: ₹ " + price + "</p>");
            out.println("<p>Thank you for shopping with us!</p>");
            out.println("</body></html>");
        }
    }
}
