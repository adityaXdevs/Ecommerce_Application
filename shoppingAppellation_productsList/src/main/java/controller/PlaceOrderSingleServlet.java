package controller;

import java.io.IOException;
import dao.OrderDAO;
import dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/place-order-single")
public class PlaceOrderSingleServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            resp.sendRedirect("user/login.jsp?msg=Login Required");
            return;
        }

        // Safe parameter parsing
        String productIdStr = req.getParameter("productId");
        String qtyStr = req.getParameter("qty");

        if (productIdStr == null || qtyStr == null) {
            resp.sendRedirect("user/buy-now.jsp?msg=Invalid Product or Quantity");
            return;
        }

        int productId = Integer.parseInt(productIdStr);
        int qty = Integer.parseInt(qtyStr);

        // Other order details
        String fullname = req.getParameter("fullname");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String payment = req.getParameter("payment"); // COD / CARD / UPI

        // Validate numeric total
        double total = 0;
        try {
            String totalStr = req.getParameter("total");
            if (totalStr != null) {
                total = Double.parseDouble(totalStr);
            }
        } catch (NumberFormatException e) {
            resp.sendRedirect("user/buy-now.jsp?msg=Invalid Total Amount");
            return;
        }

        // Place order
        OrderDAO orderDao = new OrderDAO();
        ProductDAO productDao = new ProductDAO();

        boolean orderPlaced = orderDao.placeSingleOrderCOD(userId, productId, qty, fullname, phone, address);

        if (orderPlaced) {
            // Reduce product quantity safely
            boolean quantityUpdated = productDao.reduceProductQuantity(productId, qty);
            if (!quantityUpdated) {
                // Log warning but still show success
                System.err.println("Warning: Could not update product quantity for productId " + productId);
            }
            resp.sendRedirect("user/order-success.jsp");
        } else {
            resp.sendRedirect("user/buy-now.jsp?msg=Order Failed");
        }
    }
}
