<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO, model.Product" %>
<%@ include file="include/header.jsp" %>

<%
    String idParam = request.getParameter("id");
    if (idParam == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    int id;
    try { id = Integer.parseInt(idParam); } 
    catch (Exception e) { response.sendRedirect("index.jsp"); return; }

    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
    if (p == null) { response.sendRedirect("index.jsp"); return; }

    int stock = p.getQuantity();
    boolean loggedIn = session.getAttribute("userId") != null;
    String msg = request.getParameter("msg");
    boolean outOfStockMsg = "Out of Stock".equals(msg) || stock == 0;
%>

<style>
/* ===== GLOBAL RESET ===== */
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

/* ===== PAGE BACKGROUND (FIX) ===== */
body{
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: linear-gradient(135deg, #020617, #0f172a);
    color:#ffffff;
    min-height:100vh;
}

/* ===== PAGE ===== */
.product-page{
    width:92%;
    max-width:1200px;
    margin:40px auto;
}

/* BACK BUTTON */
.back-btn{
    background:rgba(255,255,255,0.12);
    color:#fff;
    border:none;
    padding:8px 16px;
    border-radius:14px;
    cursor:pointer;
    font-weight:600;
    transition:.3s ease;
    margin-bottom:24px;
}
.back-btn:hover{
    background:rgba(255,255,255,0.25);
}

/* ===== PRODUCT CARD / GLASS ===== */
.product-card{
    display:grid;
    grid-template-columns:1fr 1.3fr;
    gap:50px;
    padding:36px 32px;
    border-radius:24px;
    background:rgba(255,255,255,0.12);
    backdrop-filter:blur(18px);
    box-shadow:0 40px 80px rgba(0,0,0,0.55);
    color:#ffffff;
}

/* MAIN IMAGE */
.main-img{
    width:100%;
    height:420px;
    object-fit:contain;
    border-radius:18px;
    background:rgba(255,255,255,0.05);
}

/* THUMBNAILS */
.thumb-row{
    display:flex;
    gap:12px;
    justify-content:center;
    margin-top:14px;
}
.thumb{
    width:72px;
    height:72px;
    object-fit:contain;
    border-radius:12px;
    padding:6px;
    cursor:pointer;
    border:2px solid transparent;
    transition:.2s ease;
    background:rgba(255,255,255,0.05);
}
.thumb:hover{
    transform:translateY(-2px);
}
.thumb.active{
    border-color:#60a5fa;
    box-shadow:0 0 0 2px rgba(96,165,250,0.2);
}

/* PRODUCT DETAILS */
.product-title{
    font-size:28px;
    font-weight:700;
}
.product-brand{
    color:#cbd5f5;
    margin:6px 0 12px;
}
.product-price{
    font-size:26px;
    font-weight:700;
    color:#f87171;
    margin-bottom:16px;
}
.product-desc{
    color:#e2e8f0;
    line-height:1.6;
}

/* STOCK ERROR */
.stock-error{
    background:rgba(254,202,202,0.25);
    color:#ef4444;
    padding:10px;
    border-radius:12px;
    font-weight:bold;
    margin:14px 0;
}

/* QUANTITY */
.qty-box{
    margin:18px 0;
}
.qty-box input{
    width:90px;
    padding:10px;
    border-radius:12px;
    border:1px solid rgba(255,255,255,0.25);
    background:rgba(255,255,255,0.05);
    color:#fff;
}

/* CTA BUTTONS */
.cta-box{
    margin-top:24px;
    display:flex;
    flex-direction:column;
    gap:12px;
}
.action-btn{
    width:100%;
    padding:16px;
    border-radius:18px;
    font-size:16px;
    font-weight:700;
    border:none;
    cursor:pointer;
    transition:.3s ease;
    text-align:center;
}
.add-btn{
    background:linear-gradient(90deg,#22c55e,#16a34a);
    color:#fff;
}
.buy-btn{
    background:linear-gradient(90deg,#3b82f6,#2563eb);
    color:#fff;
}
.action-btn:disabled{
    opacity:0.5;
    cursor:not-allowed;
}

/* SPECIFICATIONS */
.specs{
    margin-top:40px;
    padding:28px;
    border-radius:20px;
    background:rgba(255,255,255,0.08);
    color:#cbd5f5;
}
.specs h3{
    margin-bottom:16px;
    color:#ffffff;
}

</style>

<div class="product-page">

    <button class="back-btn" onclick="history.back()">← Back</button>

    <div class="product-card">

        <!-- IMAGE SECTION -->
        <div>
            <img id="mainImg"
                 src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>"
                 class="main-img">

            <div class="thumb-row">
                <% if(p.getImage1() != null){ %>
                    <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage1()%>" class="thumb active" onclick="changeImage(this)">
                <% } %>
                <% if(p.getImage2() != null && !p.getImage2().isEmpty()){ %>
                    <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage2()%>" class="thumb" onclick="changeImage(this)">
                <% } %>
                <% if(p.getImage3() != null && !p.getImage3().isEmpty()){ %>
                    <img src="<%=request.getContextPath()%>/product-images/<%=p.getImage3()%>" class="thumb" onclick="changeImage(this)">
                <% } %>
            </div>
        </div>

        <!-- DETAILS SECTION -->
        <div>
            <div class="product-title"><%= p.getName() %></div>
            <div class="product-brand">Brand: <%= p.getBrand() %></div>
            <div class="product-price">₹ <%= p.getPrice() %></div>
            <p class="product-desc"><%= p.getDescription() %></p>

            <% if(outOfStockMsg){ %>
                <div class="stock-error">Out of Stock</div>
            <% } %>

            <div class="qty-box">
                <label><b>Quantity</b></label><br>
                <input type="number" id="qty" value="1" min="1" oninput="checkStock()">
                <div id="stockMsg" class="stock-error" style="display:none">
                    Quantity exceeds available stock
                </div>
            </div>

            <div class="cta-box">
                <% if(loggedIn){ %>
                    <form action="<%=request.getContextPath()%>/add-to-cart" method="post" onsubmit="return validateSubmit()">
                        <input type="hidden" name="id" value="<%= p.getId() %>">
                        <input type="hidden" name="qty" id="hiddenQty">
                        <button type="submit" class="action-btn add-btn" onclick="setQty()" <%= outOfStockMsg ? "disabled" : "" %>>
                            Add to Cart
                        </button>
                    </form>
                <% } else { %>
                    <a href="login.jsp?msg=Please+Login" class="action-btn add-btn">Add to Cart</a>
                <% } %>

                <button class="action-btn buy-btn" id="buyBtn" onclick="buyNow(<%= p.getId() %>)" <%= outOfStockMsg ? "disabled" : "" %>>
                    Buy Now
                </button>
            </div>
        </div>

    </div>

    <div class="specs">
        <h3>Specifications</h3>
        <p><%= p.getSpecifications() %></p>
    </div>

</div>

<script>
const MAX_STOCK = <%= stock %>;

function checkStock(){
    const qty = +document.getElementById("qty").value;
    const disable = qty > MAX_STOCK;

    document.getElementById("stockMsg").style.display = disable ? "block" : "none";

    if(document.getElementById("addBtn")) document.getElementById("addBtn").disabled = disable;
    document.getElementById("buyBtn").disabled = disable;
}

function setQty(){
    document.getElementById("hiddenQty").value = document.getElementById("qty").value;
}

function validateSubmit(){
    return document.getElementById("qty").value <= MAX_STOCK;
}

function buyNow(id){
    <% if(!loggedIn){ %>
        window.location.href="login.jsp?msg=Please+Login";
        return;
    <% } %>
    const qty = document.getElementById("qty").value;
    if(qty > MAX_STOCK) return;
    window.location.href="buy-now.jsp?id="+id+"&qty="+qty;
}

function changeImage(thumb){
    document.getElementById("mainImg").src = thumb.src;
    document.querySelectorAll(".thumb").forEach(img => img.classList.remove("active"));
    thumb.classList.add("active");
}
</script>

<%@ include file="include/footer.jsp" %>
