<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="dao.OrderDAO" %>
<%@ page import="model.Order" %>

<%@ include file="include/header.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<!-- Font Awesome -->
<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

/* ================= ROOT ================= */
:root {
    --bg: #f8fafc;
    --card: #ffffff;
    --text: #0f172a;
    --muted: #64748b;
    --border: #e2e8f0;
    --primary: #2563eb;
    --danger: #dc2626;
    --success: #16a34a;
    --warning: #f59e0b;
}

/* ================= CONTENT ================= */
body {
    background: var(--bg);
    font-family: "Segoe UI", Arial, sans-serif;
}

.content-area {
    margin-left: 240px; /* sidebar width */
    padding: 24px;
}

/* ================= PAGE HEADER ================= */
.page-head {
    margin-bottom: 20px;
}

.page-head h2 {
    font-size: 26px;
    font-weight: 600;
    color: var(--text);
}

/* ================= ORDER GRID ================= */
.order-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 20px;
}

/* ================= ORDER CARD ================= */
.order-card {
    background: var(--card);
    border: 1px solid var(--border);
    border-radius: 14px;
    padding: 18px;
    box-shadow: 0 6px 20px rgba(15, 23, 42, 0.05);
    transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.order-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 12px 30px rgba(15, 23, 42, 0.12);
}

/* ================= ORDER TOP ================= */
.order-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 12px;
}

.order-id {
    font-size: 15px;
    font-weight: 600;
    color: var(--text);
}

/* ================= BADGES ================= */
.badge {
    padding: 4px 12px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
    text-transform: uppercase;
}

/* Status colors */
.badge.pending {
    background: #fef3c7;
    color: #92400e;
}
.badge.packing {
    background: #e0f2fe;
    color: #0369a1;
}
.badge.shipped {
    background: #ede9fe;
    color: #6d28d9;
}
.badge.delivered {
    background: #dcfce7;
    color: #166534;
}
.badge.cancelled {
    background: #fee2e2;
    color: #991b1b;
}

/* ================= TEXT ================= */
.order-card p {
    font-size: 14px;
    margin-bottom: 6px;
    color: var(--text);
}

.order-card .price {
    font-size: 20px;
    font-weight: 700;
    color: var(--primary);
    margin: 10px 0;
}

/* ================= FORM ================= */
.order-card form {
    margin-top: 10px;
}

.order-card select {
    width: 100%;
    padding: 8px 10px;
    border-radius: 8px;
    border: 1px solid var(--border);
    font-size: 14px;
    margin-bottom: 8px;
}

/* ================= BUTTONS ================= */
button {
    width: 100%;
    padding: 9px;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.2s ease, transform 0.1s ease;
}

button:active {
    transform: scale(0.97);
}

/* Update */
button.update {
    background: var(--primary);
    color: #fff;
}
button.update:hover {
    background: #1d4ed8;
}

/* Delete */
button.delete {
    background: var(--danger);
    color: #fff;
    margin-top: 6px;
}
button.delete:hover {
    background: #b91c1c;
}

/* ================= RESPONSIVE ================= */
@media (max-width: 768px) {
    .content-area {
        margin-left: 0;
        padding: 16px;
    }

    .order-grid {
        grid-template-columns: 1fr;
    }
}

</style>
</head>

<body>

<%
    OrderDAO dao = new OrderDAO();
    List<Order> orders = dao.getAllOrders();
%>

    <!-- ===== CONTENT ===== -->
    <main class="content-area">
	 <div class="page-container">
        <div class="page-head">
            <h2>Manage Orders</h2>
        </div>

        <div class="order-grid">
        <% for(Order o : orders) { %>
            <div class="order-card">

                <div class="order-top">
                    <div class="order-id">#<%=o.getId()%></div>
                    <span class="badge <%=o.getStatus().toLowerCase()%>">
                        <%=o.getStatus()%>
                    </span>
                </div>

                <p><b>User:</b> <%=o.getUserName()%></p>
                <p><b>Items:</b> <%=o.getItemCount()%></p>
                <p class="price">₹ <%=o.getTotalAmount()%></p>
                <p style="color:#64748b;"><%=o.getOrderDate()%></p>

                <form action="../UpdateOrderStatus" method="post">
                    <input type="hidden" name="id" value="<%=o.getId()%>">
                    <select name="status">
                        <option <%=o.getStatus().equals("Pending")?"selected":""%>>Pending</option>
                        <option <%=o.getStatus().equals("Packing")?"selected":""%>>Packing</option>
                        <option <%=o.getStatus().equals("Shipped")?"selected":""%>>Shipped</option>
                        <option <%=o.getStatus().equals("Delivered")?"selected":""%>>Delivered</option>
                        <option <%=o.getStatus().equals("Cancelled")?"selected":""%>>Cancelled</option>
                    </select>
                    <button class="update">Update Status</button>
                </form>

                <% if(!o.getStatus().equals("Delivered")) { %>
                <form action="<%=request.getContextPath()%>/DeleteOrder" method="post"
      				onsubmit="return confirm('Delete this order?')">
    				<input type="hidden" name="id" value="<%=o.getId()%>">
    				<button class="delete">Delete Order</button>
				</form>

                <% } %>

            </div>
        <% } %>
        </div>

    </main>

</div>

</body>
</html>
