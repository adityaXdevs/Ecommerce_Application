<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO,model.Product" %>
<%@ include file="include/header.jsp" %>

<%
    /* ===== SAFE PARAMETER HANDLING ===== */
    String idStr = request.getParameter("id");
    String qtyStr = request.getParameter("qty");

    if (idStr == null || qtyStr == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int id = Integer.parseInt(idStr);
    int qty = Integer.parseInt(qtyStr);

    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);

    if (p == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    if (qty > p.getQuantity()) {
        response.sendRedirect("product-detail.jsp?id=" + id + "&msg=Out-of-Stock");
        return;
    }

    double total = p.getPrice() * qty;
%>

<style>
/* ===== GLOBAL BACKGROUND ===== */
/* ===== PAGE WRAPPER ===== */
.buy-page {
    width: 95%;
    max-width: 1100px;
    margin: 50px auto;
}

/* ===== CARD ===== */
.buy-card {
    background: rgba(15, 23, 42, 0.8); /* matches body */
    backdrop-filter: blur(18px);
    border-radius: 22px;
    padding: 35px;
    box-shadow: 0 30px 70px rgba(0,0,0,0.6);
    border: 1px solid rgba(148,163,184,0.15);
}

/* ===== TITLE ===== */
.buy-title {
    font-size: 30px;
    font-weight: 700;
    text-align: center;
    margin-bottom: 35px;
    color: #f8fafc;
}

/* ===== LAYOUT ===== */
.buy-layout {
    display: grid;
    grid-template-columns: 1fr 1.4fr;
    gap: 35px;
}

/* ===== PRODUCT BOX ===== */
.product-box {
    text-align: center;
}

.product-img {
    width: 100%;
    max-height: 260px;
    object-fit: contain;
    background: rgba(30,41,59,0.6);
    border-radius: 18px;
    padding: 18px;
    margin-bottom: 16px;
}

.product-name {
    font-weight: 700;
    font-size: 18px;
    margin-top: 8px;
    color: #e5e7eb;
}

.product-brand {
    color: #94a3b8;
    font-size: 14px;
    margin-top: 4px;
}

.product-price {
    font-size: 26px;
    font-weight: 700;
    color: #f87171; /* soft red for dark mode */
    margin-top: 10px;
}

/* ===== SUMMARY ===== */
.summary-box {
    background: linear-gradient(135deg, #020617, #111827);
    border-radius: 18px;
    padding: 26px;
    margin-bottom: 22px;
    border: 1px solid rgba(148,163,184,0.15);
}

.summary-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 12px;
    color: #cbd5f5;
}

.summary-row.total {
    font-size: 22px;
    font-weight: 700;
    color: #f8fafc;
}

/* ===== BUTTONS ===== */
.primary-btn {
    width: 100%;
    padding: 16px;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    border: none;
    border-radius: 14px;
    color: #020617;
    font-size: 17px;
    font-weight: 700;
    cursor: pointer;
    transition: .3s ease;
}

.primary-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 18px 35px rgba(34,197,94,0.45);
}

.secondary-btn {
    width: 100%;
    padding: 14px;
    margin-top: 12px;
    background: transparent;
    border: 1px solid rgba(148,163,184,0.4);
    border-radius: 14px;
    font-weight: 600;
    color: #e5e7eb;
    cursor: pointer;
    transition: .3s ease;
}

.secondary-btn:hover {
    background: rgba(148,163,184,0.12);
}

</style>

<div class="buy-page">
    <div class="buy-card">
        <div class="buy-title">Checkout</div>

        <div class="buy-layout">

            <!-- PRODUCT INFO -->
            <div class="product-box">
                <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>" class="product-img">
                <div class="product-name"><%=p.getName()%></div>
                <div class="product-brand">Brand: <%=p.getBrand()%></div>
                <div class="product-price">₹ <%=p.getPrice()%></div>
            </div>

            <!-- SUMMARY -->
            <div>
                <div class="summary-box">
                    <div class="summary-row">
                        <span>Price</span>
                        <span>₹ <%=p.getPrice()%></span>
                    </div>

                    <div class="summary-row">
                        <span>Quantity</span>
                        <span><%=qty%></span>
                    </div>

                    <div class="summary-row total">
                        <span>Total</span>
                        <span>₹ <%=total%></span>
                    </div>
                </div>

                <form action="checkout-buy.jsp" method="post">
                    <input type="hidden" name="productId" value="<%=id%>">
                    <input type="hidden" name="qty" value="<%=qty%>">
                    <input type="hidden" name="total" value="<%=total%>">

                    <button class="primary-btn">Continue to Payment</button>
                </form>

                <button class="secondary-btn" onclick="history.back()">← Back</button>
            </div>

        </div>
    </div>
</div>