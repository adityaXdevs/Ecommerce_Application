<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>
<%@ page import="dao.CartDAO, model.Product, java.util.*" %>

<%
    CartDAO cartDao = new CartDAO();
    List<Product> cart = cartDao.getCartProducts(userId);

    double grandTotal = 0;
    for (Product p : cart) {
        grandTotal += p.getPrice() * p.getQuantity();
    }
%>

<style>
/* ================= GLOBAL ================= */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

/* ================= CART PAGE ================= */
.cart-page {
    width: 95%;
    max-width: 1150px;
    margin: 40px auto;
}

/* TITLE */
.cart-title {
    font-size: 30px;
    font-weight: 700;
    margin-bottom: 25px;
    color: #64748b;
}

/* EMPTY CART */
.empty-cart {
    text-align: center;
    color: #64748b;
    font-size: 18px;
    padding: 60px;
    background: #ffffff;
    border-radius: 18px;
    box-shadow: 0 12px 30px rgba(30,41,59,0.15);
}

/* ================= CART ITEM ================= */
.cart-item {
    display: grid;
    grid-template-columns: 130px 1fr;
    gap: 20px;
    padding: 20px;
    background: #ffffff;
    border-radius: 18px;
    margin-bottom: 18px;
    box-shadow: 0 12px 28px rgba(30,41,59,0.14);
    align-items: center;
}

/* IMAGE */
.cart-img img {
    width: 120px;
    height: 120px;
    object-fit: contain;
    background: #f1f5f9;
    border-radius: 14px;
    padding: 10px;
}

/* DETAILS */
.cart-details h4 {
    margin: 0;
    color: #64748b;
    font-size: 18px;
    font-weight: 700;
}

.cart-price {
    font-size: 20px;
    font-weight: 700;
    color: #16a34a;
    margin: 8px 0;
}

.cart-total {
    font-size: 14px;
    color: #475569;
}

/* ================= ACTIONS (NO MOVEMENT) ================= */
.cart-actions {
    display: flex;
    align-items: center;
    color: #64748b;
    gap: 12px;
    margin-top: 14px;
    flex-wrap: nowrap;
}

/* QUANTITY */
.qty-input {
    width: 70px;
    min-width: 70px;
    padding: 8px;
    text-align: center;
    border-radius: 10px;
    border: 1px solid #c7d2fe;
}

/* QTY BUTTON */
.qty-btn {
    padding: 8px 14px;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    border: none;
    color: white;
    border-radius: 10px;
    cursor: pointer;
    font-weight: 600;
    transition: box-shadow 0.3s ease;
}

.qty-btn:hover {
    box-shadow: 0 6px 14px rgba(22,163,74,0.35);
}

/* REMOVE BUTTON */
.remove-btn {
    background: transparent;
    border: none;
    color: #ef4444;
    cursor: pointer;
    font-weight: 700;
    white-space: nowrap;
}

/* ================= SUMMARY ================= */
.cart-summary {
    background: linear-gradient(135deg, #1e293b, #0f172a);
    color: white;
    padding: 26px;
    border-radius: 20px;
    margin-top: 30px;
    box-shadow: 0 15px 35px rgba(15,23,42,0.4);
}

.cart-summary h3 {
    margin: 0 0 10px;
    font-size: 18px;
    color: #c7d2fe;
}

.cart-summary h2 {
    margin: 0;
    font-size: 30px;
}

/* CHECKOUT BUTTON */
.checkout-btn {
    width: 100%;
    margin-top: 18px;
    padding: 16px;
    background: linear-gradient(135deg, #6366f1, #4f46e5);
    border: none;
    border-radius: 16px;
    color: white;
    font-size: 17px;
    font-weight: 700;
    cursor: pointer;
    transition: box-shadow 0.3s ease;
}

.checkout-btn:hover {
    box-shadow: 0 14px 26px rgba(79,70,229,0.45);
}

/* ================= PRODUCT PAGE BUTTON FIX ================= */
.back-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: rgba(255,255,255,0.12);
    color: #fff;
    border: none;
    padding: 8px 16px;
    border-radius: 14px;
    cursor: pointer;
    font-weight: 600;
    transition: background 0.3s ease;
    margin-bottom: 24px;
}

.back-btn:hover {
    background: rgba(255,255,255,0.25);
}

/* ================= RESPONSIVE ================= */
@media (max-width: 640px) {

    .cart-item {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .cart-actions {
        justify-content: center;
    }

}

</style>

<div class="cart-page">

    <div class="cart-title">My Shopping Cart</div>

    <% if (cart.isEmpty()) { %>

        <div class="empty-cart">
            🛒 Your cart is empty <br><br>
            Start shopping and add items to your cart
        </div>

    <% } else { %>

        <% for (Product p : cart) {
               double total = p.getPrice() * p.getQuantity();
        %>

        <div class="cart-item">

            <div class="cart-img">
                <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>">
            </div>

            <div class="cart-details">
                <h4><%= p.getName() %></h4>

                <div class="cart-price">
                    ₹ <%= p.getPrice() %>
                </div>

                <div class="cart-total">
                    Item Total: ₹ <%= total %>
                </div>

                <div class="cart-actions">
                    <form action="<%=request.getContextPath()%>/update-cart" method="post">
                        <input type="hidden" name="cartId" value="<%= p.getCartId() %>">
                        <input type="number" name="qty" min="1"
                               value="<%= p.getQuantity() %>"
                               class="qty-input">
                        <button class="qty-btn">Update</button>
                    </form>

                    <a href="<%=request.getContextPath()%>/remove-cart-item?cid=<%=p.getCartId()%>"
                       class="remove-btn">
                       Remove
                    </a>
                </div>
            </div>

        </div>

        <% } %>

        <div class="cart-summary">
            <h3>Grand Total</h3>
            <h2>₹ <%= grandTotal %></h2>

            <a href="<%=request.getContextPath()%>/user/checkout.jsp">
                <button class="checkout-btn">
                    Proceed to Checkout
                </button>
            </a>
        </div>

    <% } %>

</div>

<%@ include file="include/footer.jsp" %>
