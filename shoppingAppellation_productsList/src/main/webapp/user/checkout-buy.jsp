<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<%
    int productId = Integer.parseInt(request.getParameter("productId"));
    int qty = Integer.parseInt(request.getParameter("qty"));
    double total = Double.parseDouble(request.getParameter("total"));
%>

<style>
/* ===== GLOBAL THEME ===== */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

/* ===== PAGE LAYOUT ===== */
.checkout-page {
    width: 95%;
    max-width: 850px;
    margin: 40px auto;
}

/* ===== HEADER ===== */
.checkout-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 25px;
}

.checkout-title {
    font-size: 28px;
    font-weight: 700;
    color: #1e293b;
}

/* ===== BACK BUTTON ===== */
.back-btn {
    background: #ffffff;
    border: 1px solid #c7d2fe;
    padding: 8px 16px;
    border-radius: 10px;
    cursor: pointer;
    font-weight: 600;
    color: #4338ca;
    transition: 0.3s;
}
.back-btn:hover {
    background: #eef2ff;
}

/* ===== CARD ===== */
.checkout-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 28px;
    box-shadow: 0 15px 35px rgba(30,41,59,0.15);
}

/* ===== FORM ===== */
.checkout-form {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.full {
    grid-column: span 2;
}

/* ===== INPUTS ===== */
.checkout-card label {
    font-size: 14px;
    font-weight: 600;
    color: #334155;
}

.checkout-card input,
.checkout-card textarea {
    width: 100%;
    padding: 12px;
    margin-top: 6px;
    border-radius: 10px;
    border: 1px solid #c7d2fe;
    font-size: 14px;
    transition: 0.3s;
}

.checkout-card input:focus,
.checkout-card textarea:focus {
    border-color: #6366f1;
    outline: none;
    box-shadow: 0 0 0 2px rgba(99,102,241,0.2);
}

/* ===== SUMMARY ===== */
.checkout-summary {
    margin-top: 10px;
    padding: 18px;
    background: linear-gradient(135deg, #6366f1, #4f46e5);
    border-radius: 14px;
    font-size: 20px;
    font-weight: 700;
    color: #ffffff;
    text-align: right;
}

/* ===== BUTTON ===== */
.place-order-btn {
    margin-top: 25px;
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    border: none;
    border-radius: 14px;
    color: #ffffff;
    font-size: 17px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.place-order-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 10px 20px rgba(22,163,74,0.35);
}
</style>

<div class="checkout-page">

    <div class="checkout-header">
        <button class="back-btn" onclick="history.back()">← Back</button>
        <div class="checkout-title">Checkout</div>
    </div>

    <div class="checkout-card">

        <form action="payment.jsp" method="post" class="checkout-form">

            <div>
                <label>Full Name</label>
                <input type="text" name="fullname" placeholder="Enter your full name" required>
            </div>

            <div>
                <label>Phone Number</label>
                <input type="text" name="phone" placeholder="Enter mobile number" required>
            </div>

            <div class="full">
                <label>Delivery Address</label>
                <textarea name="address" rows="3" placeholder="House no, street, city, pincode" required></textarea>
            </div>

            <!-- ORDER SUMMARY -->
            <div class="checkout-summary full">
                Total Payable: ₹ <%= total %>
            </div>

            <!-- HIDDEN DATA -->
            <input type="hidden" name="productId" value="<%=productId%>">
            <input type="hidden" name="qty" value="<%=qty%>">
            <input type="hidden" name="total" value="<%=total%>">

            <div class="full">
                <button type="submit" class="place-order-btn">
                    Confirm & Place Order
                </button>
            </div>

        </form>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
