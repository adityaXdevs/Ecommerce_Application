<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Product" %>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    String searchQuery = (String) request.getAttribute("searchQuery");
%>

<style>
/* ===== PRODUCT GRID ===== */
/* ===== PAGE BACKGROUND ===== */
body {
    background: #f8fafc; /* light neutral background */
    font-family: 'Segoe UI', Tahoma, sans-serif;
    padding: 20px;
}

/* ===== BACK BUTTON ===== */
.back-btn {
    display: inline-block;
    margin-bottom: 20px;
    padding: 10px 18px;
    background: #38bdf8; /* light blue */
    color: #ffffff;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    box-shadow: 0 4px 10px rgba(56,189,248,0.3);
    transition: background 0.2s ease, transform 0.1s ease, box-shadow 0.2s ease;
}

.back-btn:hover {
    background: #0ea5e9;
    transform: translateY(-1px);
    box-shadow: 0 6px 14px rgba(14,165,233,0.35);
}

/* ===== PAGE TITLE ===== */
h2 {
    font-size: 22px;
    font-weight: 600;
    color: #1e293b;
    margin-bottom: 18px;
}

/* ===== PRODUCT GRID ===== */
.product-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
    gap: 20px;
    justify-items: center;
}

/* ===== PRODUCT CARD ===== */
.product-card {
    background: #ffffff; /* light card background */
    border-radius: 14px;
    padding: 15px;
    text-align: center;
    width: 100%;
    max-width: 220px;
    box-shadow: 0 4px 18px rgba(0,0,0,0.08);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    display: flex;
    flex-direction: column;
    align-items: center;
}

.product-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 28px rgba(0,0,0,0.12);
}

/* ===== PRODUCT IMAGE ===== */
.product-img {
    width: 100%;
    height: 180px;
    object-fit: contain;
    display: block;
    margin: 0 auto 12px;
}

/* ===== PRODUCT DETAILS ===== */
.product-card h4 {
    font-size: 16px;
    font-weight: 600;
    color: #1e293b;
    margin-bottom: 6px;
}

.product-card .brand {
    font-size: 13px;
    color: #64748b;
    margin-bottom: 8px;
}

.product-card .price {
    font-size: 18px;
    font-weight: 700;
    color: #16a34a;
    margin-bottom: 8px;
}

.product-card .stock {
    font-size: 13px;
    font-weight: 500;
}

.product-card .stock.in {
    color: #16a34a;
}

.product-card .stock.out {
    color: #dc2626;
}

/* ===== RESPONSIVE ===== */
@media(max-width:768px){
    .product-grid{
        grid-template-columns: 1fr 1fr;
    }
}

@media(max-width:480px){
    .product-grid{
        grid-template-columns: 1fr;
    }
}

</style>

<!-- BACK TO HOME BUTTON -->
<a href="<%= request.getContextPath() %>/user/index.jsp" class="back-btn">
    ← Back to Home
</a>

<!-- PAGE TITLE -->
<h2>Search Results for: "<%= searchQuery %>"</h2>

<% if (products == null || products.isEmpty()) { %>
    <p>No products found.</p>
<% } else { %>
    <div class="product-grid">
        <% for (Product p : products) { %>
            <div class="product-card">
                <img src="../product-images/<%= p.getImage1() %>" alt="<%= p.getName() %>" class="product-img">
                <h4><%= p.getName() %></h4>
                <p class="brand"><%= p.getBrand() %></p>
                <p class="price">₹ <%= p.getPrice() %></p>
                <p class="stock <%= p.getQuantity() == 0 ? "out" : "in" %>">
                    Available: <%= p.getQuantity() %>
                </p>
            </div>
        <% } %>
    </div>
<% } %>


<%@ include file="include/footer.jsp" %>
