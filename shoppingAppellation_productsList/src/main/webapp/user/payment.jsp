<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<%
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String total = request.getParameter("total");
    String isCart = request.getParameter("cart");
%>

<style>
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

<!-- /* ===== GLOBAL ===== */
*{
    box-sizing:border-box;
    font-family:'Segoe UI', Tahoma, sans-serif;
}

/* ===== PAGE BACKGROUND ===== */
.payment-page{
    max-width:520px;
    margin:60px auto;
    padding:36px 30px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    border-radius:22px;
    box-shadow:0 40px 80px rgba(0,0,0,0.55);
    color:#fff;
}

/* ===== TITLE ===== */
.payment-title{
    font-size:26px;
    font-weight:700;
    margin-bottom:24px;
    text-align:center;
}

/* ===== OPTION ===== */
.payment-option{
    display:flex;
    align-items:center;
    gap:14px;
    padding:16px;
    border-radius:16px;
    border:1px solid rgba(255,255,255,0.25);
    margin-bottom:14px;
    cursor:pointer;
    transition:.3s ease;
}

.payment-option input{
    transform:scale(1.2);
}

.payment-option:hover{
    background:rgba(255,255,255,0.15);
    border-color:#60a5fa;
}

/* ===== SUMMARY ===== */
.payment-summary{
    margin-top:24px;
    font-size:22px;
    font-weight:700;
    text-align:right;
}

/* ===== BUTTON ===== */
.pay-btn{
    margin-top:26px;
    width:100%;
    padding:16px;
    border:none;
    border-radius:18px;
    background:linear-gradient(90deg,#3b82f6,#2563eb);
    color:#fff;
    font-size:16px;
    font-weight:600;
    cursor:pointer;
    transition:.3s ease;
}

.pay-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 18px 35px rgba(59,130,246,0.6);
}
</style>

<div class="payment-page">

    <div class="payment-title">💳 Select Payment Method</div>

    <form action="redirect-payment.jsp" method="post">

        <!-- COMMON DATA -->
        <input type="hidden" name="fullname" value="<%=fullname%>">
        <input type="hidden" name="phone" value="<%=phone%>">
        <input type="hidden" name="address" value="<%=address%>">
        <input type="hidden" name="total" value="<%=total%>">

        <% if(isCart != null){ %>
            <input type="hidden" name="cart" value="true">
        <% } %>

        <%
            String productId = request.getParameter("productId");
            String qty = request.getParameter("qty");
        %>

        <% if(productId != null && qty != null){ %>
            <input type="hidden" name="productId" value="<%=productId%>">
            <input type="hidden" name="qty" value="<%=qty%>">
        <% } %>

        <label class="payment-option">
            <input type="radio" name="payment" value="COD" required>
            Cash on Delivery
        </label>

        <label class="payment-option">
            <input type="radio" name="payment" value="CARD">
            Credit / Debit Card
        </label>

        <div class="payment-summary">
            Total: ₹ <%= total %>
        </div>

        <button class="pay-btn">
            Continue & Place Order
        </button>

    </form>

</div>

