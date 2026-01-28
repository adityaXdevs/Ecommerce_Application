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
/* ================= BODY ================= */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

/* ================= CHECKOUT PAGE ================= */
.checkout-page {
    width: 90%;
    max-width: 900px;
    margin: 30px auto;
}

/* ================= TITLE ================= */
.checkout-title {
    font-size: 26px;
    font-weight: 700;
    margin-bottom: 20px;
    color: #f8fafc;
}

/* ================= BACK BUTTON ================= */
.back-btn {
    background: rgba(255,255,255,0.08);
    border: 1px solid rgba(255,255,255,0.2);
    padding: 8px 18px;
    border-radius: 14px;
    cursor: pointer;
    color: #e5e7eb;
    margin-bottom: 20px;
    font-weight: 600;
    transition: 0.3s ease;
}

.back-btn:hover {
    background: rgba(255,255,255,0.18);
}

/* ================= CARD ================= */
.checkout-card {
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(18px);
    border-radius: 20px;
    padding: 28px;
    box-shadow: 0 25px 60px rgba(0,0,0,0.55);
}

/* ================= FORM GRID ================= */
.checkout-form {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

/* FULL WIDTH */
.full {
    grid-column: span 2;
}

/* ================= LABEL ================= */
.checkout-card label {
    font-weight: 600;
    font-size: 14px;
    margin-bottom: 6px;
    display: block;
    color: #cbd5f5;
}

/* ================= INPUTS ================= */
.checkout-card input,
.checkout-card textarea {
    width: 100%;
    padding: 12px 14px;
    border-radius: 12px;
    border: 1px solid rgba(255,255,255,0.25);
    font-size: 14px;
    background: rgba(255,255,255,0.05);
    color: #f8fafc;
    outline: none;
    transition: 0.3s ease;
}

.checkout-card textarea {
    resize: vertical;
}

/* INPUT FOCUS */
.checkout-card input:focus,
.checkout-card textarea:focus {
    border-color: #3b82f6;
    box-shadow: 0 0 0 3px rgba(59,130,246,0.25);
}

/* ================= SUMMARY ================= */
.checkout-summary {
    margin-top: 22px;
    padding: 18px;
    background: rgba(255,255,255,0.1);
    border-radius: 16px;
    font-size: 20px;
    font-weight: 700;
    text-align: right;
    color: #f8fafc;
}

/* ================= BUTTON ================= */
.place-order-btn {
    margin-top: 22px;
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #3b82f6, #2563eb);
    border: none;
    border-radius: 18px;
    color: white;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s ease;
}

.place-order-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 14px 28px rgba(59,130,246,0.45);
}

/* ================= RESPONSIVE ================= */
@media (max-width: 640px) {
    .checkout-form {
        grid-template-columns: 1fr;
    }

    .full {
        grid-column: span 1;
    }
}

</style>

<div class="checkout-page">

    <button class="back-btn" onclick="window.history.back();">
        ← Back
    </button>

    <div class="checkout-title">🧾 Checkout</div>

    <div class="checkout-card">

        <form action="<%=request.getContextPath()%>/user/payment.jsp"
      method="post"
      class="checkout-form">

    <input type="hidden" name="cart" value="true">

    <div>
        <label>Full Name</label>
        <input type="text" name="fullname" required>
    </div>

    <div>
        <label>Phone</label>
        <input type="text" name="phone" required>
    </div>

    <div class="full">
        <label>Delivery Address</label>
        <textarea name="address" rows="3" required></textarea>
    </div>

    <div class="checkout-summary full">
        Total Amount: ₹ <%= grandTotal %>
    </div>

    <input type="hidden" name="total" value="<%= grandTotal %>">

    <div class="full">
        <button type="submit" class="place-order-btn">
            Place Order
        </button>
    </div>

</form>


    </div>

</div>

<%@ include file="include/footer.jsp" %>
