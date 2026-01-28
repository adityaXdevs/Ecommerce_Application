
<%@ page import="dao.ProductDAO, dao.UserDAO, dao.OrderDAO" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<%
    
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    if (session.getAttribute("adminObj") == null) {
        response.sendRedirect("login.jsp?msg=Please login first!");
        return;
    }
%>

<%@ include file="include/header.jsp" %>


<%
    ProductDAO productDao = new ProductDAO();
    UserDAO userDao = new UserDAO();
    OrderDAO orderDao = new OrderDAO();

    int productCount = productDao.getProductCount();
    int userCount = userDao.getUserCount();
    int orderCount = orderDao.getOrderCount();
    int pendingCount = orderDao.getPendingOrders();
    int deliveredCount = orderDao.getDeliveredOrders();
    int cancelCount = orderDao.getCancelledOrders();
    
%>
<style>

/* ===== GLOBAL ===== */

.content-area {
    padding: 30px;
    background: #f8fafc;
}
body{
    margin:0;
    font-family:'Poppins', sans-serif;
    background:linear-gradient(135deg,#020617,#0f172a);
    color:#e5e7eb;
}

/* ===== MAIN CONTENT ===== */
.admin-content{
    margin-left:260px; /* sidebar width */
    padding:30px;
}

/* ===== PAGE TITLE ===== */
.admin-title{
    font-size:28px;
    font-weight:700;
    margin-bottom:30px;
    color:#f8fafc;
}

/* ===== STATS GRID ===== */
.stats-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
    gap:22px;
}

/* ===== STAT CARD ===== */
.stat-card{
    background:rgba(15,23,42,0.85);
    backdrop-filter:blur(18px);
    border-radius:20px;
    padding:24px;
    border:1px solid rgba(148,163,184,0.15);
    box-shadow:0 30px 70px rgba(0,0,0,0.6);
    transition:.3s ease;
}

.stat-card:hover{
    transform:translateY(-4px);
    box-shadow:0 40px 90px rgba(0,0,0,0.75);
}

/* ===== STAT LABEL ===== */
.stat-label{
    font-size:13px;
    color:#94a3b8;
    margin-bottom:8px;
    text-transform:uppercase;
    letter-spacing:.05em;
}

/* ===== STAT NUMBER ===== */
.stat-value{
    font-size:34px;
    font-weight:800;
    color:#f8fafc;
}

/* ===== COLOR VARIANTS ===== */
.stat-card.products{
    border-left:5px solid #60a5fa;
}

.stat-card.users{
    border-left:5px solid #22c55e;
}

.stat-card.orders{
    border-left:5px solid #fbbf24;
}

.stat-card.pending{
    border-left:5px solid #fb923c;
}

.stat-card.delivered{
    border-left:5px solid #16a34a;
}

.stat-card.cancelled{
    border-left:5px solid #ef4444;
}

/* ===== RESPONSIVE ===== */
@media(max-width:1024px){
    .admin-content{
        margin-left:0;
    }
}

</style>

<div class="admin-content">
    <div class="admin-title">Admin Dashboard</div>

    <div class="stats-grid">
        <div class="stat-card products">
            <div class="stat-label">Products</div>
            <div class="stat-value"><%=productCount%></div>
        </div>

        <div class="stat-card users">
            <div class="stat-label">Users</div>
            <div class="stat-value"><%=userCount%></div>
        </div>

        <div class="stat-card orders">
            <div class="stat-label">Orders</div>
            <div class="stat-value"><%=orderCount%></div>
        </div>

        <div class="stat-card pending">
            <div class="stat-label">Pending Orders</div>
            <div class="stat-value"><%=pendingCount%></div>
        </div>

        <div class="stat-card delivered">
            <div class="stat-label">Delivered Orders</div>
            <div class="stat-value"><%=deliveredCount%></div>
        </div>

        <div class="stat-card cancelled">
            <div class="stat-label">Cancelled Orders</div>
            <div class="stat-value"><%=cancelCount%></div>
        </div>
    </div>
</div>

