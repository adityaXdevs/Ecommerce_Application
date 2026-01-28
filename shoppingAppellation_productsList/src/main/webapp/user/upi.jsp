<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>

<style>
/* ===== GLOBAL ===== */
*{
    box-sizing:border-box;
    font-family:'Segoe UI', Tahoma, sans-serif;
}

/* ===== PAGE CONTAINER ===== */
.upi-page{
    max-width:480px;
    margin:60px auto;
    padding:36px 30px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    border-radius:22px;
    box-shadow:0 40px 80px rgba(0,0,0,0.55);
    color:#fff;
}

/* ===== TITLE ===== */
.upi-title{
    font-size:26px;
    font-weight:700;
    margin-bottom:24px;
    text-align:center;
}

/* ===== FORM ===== */
.upi-form label{
    display:block;
    margin-bottom:8px;
    font-weight:600;
    color:#cbd5f5;
}

.upi-form input[type="text"]{
    width:100%;
    padding:14px;
    border-radius:14px;
    border:1px solid rgba(255,255,255,0.25);
    background:rgba(255,255,255,0.05);
    color:#fff;
    outline:none;
    font-size:14px;
    transition:.3s ease;
}

.upi-form input[type="text"]:focus{
    border-color:#60a5fa;
    box-shadow:0 0 0 3px rgba(96,165,250,0.2);
    background:rgba(255,255,255,0.1);
}

/* ===== BUTTON ===== */
.upi-btn{
    margin-top:24px;
    width:100%;
    padding:16px;
    border:none;
    border-radius:18px;
    background:linear-gradient(90deg,#22c55e,#16a34a);
    color:#fff;
    font-weight:600;
    font-size:16px;
    cursor:pointer;
    transition:.3s ease;
}

.upi-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 18px 35px rgba(34,197,94,0.6);
}
</style>

<div class="upi-page">

    <div class="upi-title">💰 UPI Payment</div>

    <form class="upi-form" action="../place-order" method="post">

        <input type="hidden" name="fullname" value="<%=request.getParameter("fullname")%>">
        <input type="hidden" name="phone" value="<%=request.getParameter("phone")%>">
        <input type="hidden" name="address" value="<%=request.getParameter("address")%>">
        <input type="hidden" name="payment" value="UPI">

        <label>Enter UPI ID</label>
        <input type="text" name="upiId" required placeholder="example@upi">

        <button class="upi-btn">Pay & Place Order</button>
    </form>

</div>

<%@ include file="include/footer.jsp" %>
