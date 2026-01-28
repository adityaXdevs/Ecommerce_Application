<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="include/header.jsp" %>

<style>
/* ===== GLOBAL ===== */
*{
    box-sizing:border-box;
    font-family:'Segoe UI', Tahoma, sans-serif;
}

/* ===== PAGE BACKGROUND ===== */
.success-page{
    min-height:calc(100vh - 120px);
    display:flex;
    align-items:center;
    justify-content:center;
    background:radial-gradient(circle at top, #1e3a8a, #020617);
    padding:20px;
}

/* ===== CARD ===== */
.success-card{
    max-width:480px;
    width:100%;
    padding:36px 32px;
    text-align:center;
    border-radius:22px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    box-shadow:0 40px 80px rgba(0,0,0,0.55);
    color:#fff;
    animation:fadeUp .6s ease;
}

@keyframes fadeUp{
    from{opacity:0; transform:translateY(25px);}
    to{opacity:1; transform:translateY(0);}
}

/* ===== CHECK ICON ===== */
.success-icon{
    width:80px;
    height:80px;
    margin:0 auto 16px;
    border-radius:50%;
    background:linear-gradient(135deg,#22c55e,#16a34a);
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:42px;
    box-shadow:0 15px 35px rgba(34,197,94,0.5);
}

/* ===== TITLE ===== */
.success-title{
    font-size:26px;
    font-weight:700;
    margin-bottom:8px;
}

/* ===== TEXT ===== */
.success-text{
    font-size:15px;
    color:#cbd5f5;
    margin-bottom:26px;
}

/* ===== BUTTON ===== */
.success-btn{
    display:inline-block;
    padding:14px 28px;
    border-radius:16px;
    background:linear-gradient(90deg,#3b82f6,#2563eb);
    color:#fff;
    font-weight:600;
    font-size:15px;
    text-decoration:none;
    transition:0.3s ease;
}

.success-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 18px 35px rgba(59,130,246,0.6);
}
</style>

<div class="success-page">

    <div class="success-card">

        <div class="success-icon">✓</div>

        <div class="success-title">
            Order Placed Successfully
        </div>

        <div class="success-text">
            Thank you for your purchase! 🎉<br>
            Your order is confirmed and will be processed shortly.
        </div>

        <a href="index.jsp" class="success-btn">
            Continue Shopping
        </a>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
