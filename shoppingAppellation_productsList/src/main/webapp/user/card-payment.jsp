<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String payment = request.getParameter("payment");
    String total = request.getParameter("total");
    String msg = request.getParameter("msg");
    String cart = request.getParameter("cart");
    String productId = request.getParameter("productId");
    String qty = request.getParameter("qty");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Secure Payment</title>

<style>
/* ===== PAGE BACKGROUND ===== */
body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg, #eef2ff, #f8fafc);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* ===== PAYMENT CARD ===== */
.payment-card {
    width: 100%;
    max-width: 440px;
    background: #ffffff;
    border-radius: 22px;
    padding: 34px;
    box-shadow: 0 25px 45px rgba(30,41,59,0.25);
}

/* ===== HEADER ===== */
.payment-header {
    text-align: center;
    margin-bottom: 24px;
}

.payment-header h2 {
    margin: 0;
    font-size: 26px;
    font-weight: 700;
    color: #1e293b;
}

.payment-header p {
    margin-top: 6px;
    color: #64748b;
    font-size: 14px;
}

/* ===== AMOUNT ===== */
.amount-box {
    background: linear-gradient(135deg, #6366f1, #4f46e5);
    padding: 16px;
    border-radius: 14px;
    text-align: center;
    font-size: 20px;
    font-weight: 700;
    color: #ffffff;
    margin-bottom: 22px;
}

/* ===== ERROR ===== */
.error-box {
    background: #fee2e2;
    color: #991b1b;
    padding: 12px;
    border-radius: 10px;
    font-size: 14px;
    margin-bottom: 16px;
    font-weight: 600;
}

/* ===== FORM ===== */
.form-group {
    margin-bottom: 16px;
}

label {
    font-weight: 600;
    font-size: 14px;
    display: block;
    margin-bottom: 6px;
    color: #334155;
}

input, select {
    width: 100%;
    padding: 13px;
    border-radius: 12px;
    border: 1px solid #c7d2fe;
    font-size: 14px;
    outline: none;
    transition: 0.3s;
}

input:focus, select:focus {
    border-color: #6366f1;
    box-shadow: 0 0 0 2px rgba(99,102,241,0.2);
}

/* ===== ROW ===== */
.row {
    display: flex;
    gap: 14px;
}

/* ===== BUTTONS ===== */
.pay-btn {
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    border: none;
    border-radius: 16px;
    color: #ffffff;
    font-size: 17px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
    margin-top: 10px;
}

.pay-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 12px 22px rgba(22,163,74,0.35);
}

.back-btn {
    margin-top: 14px;
    width: 100%;
    padding: 14px;
    background: #ffffff;
    border: 1px solid #c7d2fe;
    border-radius: 16px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    color: #4338ca;
}

.back-btn:hover {
    background: #eef2ff;
}

/* ===== SECURITY NOTE ===== */
.secure-note {
    text-align: center;
    font-size: 12px;
    color: #64748b;
    margin-top: 14px;
}
</style>
</head>

<body>

<div class="payment-card">

    <div class="payment-header">
        <h2>Secure Card Payment</h2>
        <p>Your payment is encrypted & secure</p>
    </div>

    <div class="amount-box">
        Pay ₹ <%= total %>
    </div>

    <% if (msg != null) { %>
        <div class="error-box"><%= msg %></div>
    <% } %>

    <form action="../card-payment" method="post">

        <!-- HIDDEN DATA (LOGIC UNCHANGED) -->
        <input type="hidden" name="fullname" value="<%= fullname %>">
        <input type="hidden" name="phone" value="<%= phone %>">
        <input type="hidden" name="address" value="<%= address %>">
        <input type="hidden" name="total" value="<%= total %>">
        <input type="hidden" name="payment" value="<%= payment %>">
        <input type="hidden" name="cart" value="<%= cart %>">
        <input type="hidden" name="productId" value="<%= productId %>">
        <input type="hidden" name="qty" value="<%= qty %>">

        <div class="form-group">
            <label>Card Number</label>
            <input type="text" name="cardNumber" maxlength="16"
                   placeholder="1111 2222 3333 4444" required>
        </div>

        <div class="form-group">
            <label>Card Holder Name</label>
            <input type="text" name="holderName" placeholder="Name on card" required>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Expiry Month</label>
                <select name="expMonth" required>
                    <option value="">MM</option>
                    <option>01</option><option>02</option><option>03</option>
                    <option>04</option><option>05</option><option>06</option>
                    <option>07</option><option>08</option><option>09</option>
                    <option>10</option><option>11</option><option>12</option>
                </select>
            </div>

            <div class="form-group">
                <label>Expiry Year</label>
                <select name="expYear" required>
                    <option value="">YYYY</option>
                    <option>2025</option><option>2026</option><option>2027</option>
                    <option>2028</option><option>2029</option><option>2030</option>
                </select>
            </div>
        </div>

        <div class="form-group">
            <label>CVV</label>
            <input type="password" name="cvv" maxlength="3" placeholder="***" required>
        </div>

        <button type="submit" class="pay-btn">
            Pay ₹ <%= total %>
        </button>

    </form>

    <button class="back-btn" onclick="window.history.back()">
        ← Back
    </button>

    <div class="secure-note">
        🔒 100% Secure Payment • SSL Encrypted
    </div>

</div>

</body>
</html>
