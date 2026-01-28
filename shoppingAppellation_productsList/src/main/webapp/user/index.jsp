<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.ProductDAO, model.Product, java.util.*" %>
<%@ include file="include/header.jsp" %>

<%
    ProductDAO ref = new ProductDAO();
    List<Product> productList = ref.getAllProducts();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>MyStore+</title>

<style>
/* ===== BODY & BACKGROUND ===== */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color: #e5e7eb;
}

/* ===== PRODUCT WRAPPER ===== */
.product-wrapper {
    width: 95%;
    margin: 40px auto;
    padding: 20px;

    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 30px;
}

/* ===== PRODUCT CARD ===== */
.product-box {
    background: rgba(255,255,255,0.08);
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 20px 40px rgba(0,0,0,0.6);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
    position: relative;
    backdrop-filter: blur(14px);
}

.product-box:hover {
    transform: scale(1.03);
    box-shadow: 0 30px 70px rgba(0,0,0,0.8);
}

/* ===== PRODUCT IMAGE ===== */
.product-box img {
    width: 100%;
    height: 200px;
    object-fit: cover;
    background: rgba(255,255,255,0.05);
    transition: transform 0.3s ease;
}

.product-box:hover img {
    transform: scale(1.05);
}

/* ===== PRODUCT INFO ===== */
.product-info {
    padding: 16px;
    text-align: center;
}

.product-info h4 {
    margin: 6px 0;
    font-size: 18px;
    font-weight: 600;
    color: #ffffff;
}

.product-info p {
    font-size: 14px;
    color: #cbd5f5;
    margin: 4px 0;
}

.product-cost {
    font-size: 20px;
    font-weight: bold;
    color: #f87171;
    margin-top: 8px;
}

/* ===== ACTION BUTTONS ===== */
.action-buttons {
    display: flex;
    justify-content: center;
    gap: 10px;
    margin-top: 14px;
}

.action-buttons button {
    padding: 8px 16px;
    border: none;
    border-radius: 20px;
    cursor: pointer;
    font-weight: bold;
    transition: 0.3s ease;
}

/* ADD TO CART */
.btn-add {
    background: linear-gradient(90deg, #22c55e, #16a34a);
    color: white;
}
.btn-add:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(34,197,94,0.4);
}

/* BUY NOW */
.btn-buy {
    background: linear-gradient(90deg, #3b82f6, #2563eb);
    color: white;
}
.btn-buy:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(59,130,246,0.4);
}

/* ===== FRONTEND FEATURES ===== */

/* 1. Low Stock Badge */
.product-box .stock-badge {
    position: absolute;
    top: 12px;
    left: 12px;
    background: #ef4444;
    color: #fff;
    font-size: 12px;
    font-weight: 600;
    padding: 4px 10px;
    border-radius: 12px;
}

/* 2. Discount Price */
.product-info .discount-price {
    font-size: 15px;
    font-weight: 500;
    color: #fb7185;
    text-decoration: line-through;
    margin-left: 8px;
}

/* 3. Fade-in Animation */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.product-box {
    animation: fadeInUp 0.5s ease forwards;
}

</style>

</head>
<body>

<div class="product-wrapper">

<%
if (productList != null && !productList.isEmpty()) {
    for (Product p : productList) {
%>

    <div class="product-box">
        <% if (p.getQuantity() < 5) { %>
            <div class="stock-badge">Low Stock</div>
        <% } %>

        <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>" alt="<%=p.getName()%>">

        <div class="product-info">
            <h4><%=p.getName()%></h4>
            <p><b>Brand:</b> <%=p.getBrand()%></p>
            <p><%=p.getDescription()%></p>

            <div class="product-cost">
                ₹ <%=p.getPrice()%>
                <% if(p.getDiscountPrice() > 0) { %>
                    <span class="discount-price">₹ <%=p.getDiscountPrice()%></span>
                <% } %>
            </div>

            <p>Available: <%=p.getQuantity()%></p>

            <div class="action-buttons">
                <form action="<%=request.getContextPath()%>/add-to-cart" method="post">
                    <input type="hidden" name="id" value="<%=p.getId()%>">
                    <input type="hidden" name="qty" value="1">
                    <button class="btn-add">Add to Cart</button>
                </form>

                <form action="product-detail.jsp" method="get">
                    <input type="hidden" name="id" value="<%=p.getId()%>">
                    <button class="btn-buy">Buy Now</button>
                </form>
            </div>
        </div>
    </div>

<%
    }
} else {
%>
    <p style="text-align:center; width:100%; font-size:18px; color:#6b7280;">No products available</p>
<%
}
%>

</div>

<%@ include file="include/footer.jsp" %>

</body>
</html>
