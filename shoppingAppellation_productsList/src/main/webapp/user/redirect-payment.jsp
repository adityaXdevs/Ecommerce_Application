<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String payment = request.getParameter("payment");
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");
    String total = request.getParameter("total");

    String productId = request.getParameter("productId");
    String qty = request.getParameter("qty");
    String isCart = request.getParameter("cart");
%>

<style>
/* ===== RESET ===== */
*{
    box-sizing:border-box;
    font-family:'Segoe UI', Tahoma, sans-serif;
}

/* ===== PAGE BACKGROUND ===== */
.redirect-page{
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background:radial-gradient(circle at top, #1e3a8a, #020617);
    padding:20px;
}

/* ===== GLASS CARD ===== */
.redirect-card{
    width:100%;
    max-width:480px;
    padding:34px 28px;
    text-align:center;
    border-radius:20px;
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

/* ===== TITLE ===== */
.redirect-title{
    font-size:22px;
    font-weight:700;
    margin-bottom:10px;
}

/* ===== SUB TEXT ===== */
.redirect-text{
    font-size:14px;
    color:#cbd5f5;
    margin-bottom:24px;
}

/* ===== LOADER ===== */
.loader{
    margin:0 auto;
    width:54px;
    height:54px;
    border-radius:50%;
    border:5px solid rgba(255,255,255,0.25);
    border-top:5px solid #60a5fa;
    animation:spin 1s linear infinite;
}

@keyframes spin{
    100%{ transform:rotate(360deg); }
}

/* ===== PAYMENT BADGE ===== */
.payment-badge{
    margin-top:22px;
    display:inline-block;
    padding:6px 14px;
    border-radius:20px;
    font-size:13px;
    font-weight:600;
    background:rgba(96,165,250,0.2);
    color:#bfdbfe;
}
</style>

<div class="redirect-page">
    <div class="redirect-card">
        <div class="redirect-title">Placing Your Order</div>
        <div class="redirect-text">
            Please wait while we securely process your order
        </div>

        <div class="loader"></div>

        <div class="payment-badge">
            Payment Mode: <%= payment %>
        </div>
    </div>
</div>

<%-- ================= COD PAYMENT ================= --%>
<% if("COD".equals(payment)){ %>

<form id="autoForm"
      action="<%=request.getContextPath()%>/<%= (isCart != null ? "place-order" : "place-order-single") %>"
      method="post">

    <input type="hidden" name="fullname" value="<%=fullname%>">
    <input type="hidden" name="phone" value="<%=phone%>">
    <input type="hidden" name="address" value="<%=address%>">
    <input type="hidden" name="payment" value="COD">
    <input type="hidden" name="total" value="<%=total%>">

    <% if(isCart != null){ %>
        <input type="hidden" name="cart" value="true">
    <% } else { %>
        <input type="hidden" name="productId" value="<%=productId%>">
        <input type="hidden" name="qty" value="<%=qty%>">
    <% } %>
</form>

<script>
    document.getElementById("autoForm").submit();
</script>

<% return; } %>

<%-- ================= CARD PAYMENT (FUTURE) ================= --%>
<% if("CARD".equals(payment)){ %>

<form id="automateForm"
      action="<%=request.getContextPath()%>/user/card-payment.jsp"
      method="post">

    <input type="hidden" name="fullname" value="<%=fullname%>">
    <input type="hidden" name="phone" value="<%=phone%>">
    <input type="hidden" name="address" value="<%=address%>">
    <input type="hidden" name="payment" value="CARD">
    <input type="hidden" name="total" value="<%=total%>">

    <% if(isCart != null){ %>
        <input type="hidden" name="cart" value="true">
    <% } else { %>
        <input type="hidden" name="productId" value="<%=productId%>">
        <input type="hidden" name="qty" value="<%=qty%>">
    <% } %>
</form>

<script>
    document.getElementById("automateForm").submit();
</script>

<% return; } %>
