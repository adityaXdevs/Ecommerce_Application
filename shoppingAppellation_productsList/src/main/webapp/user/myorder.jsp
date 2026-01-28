<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp"%>
<%@ page import="java.util.*, model.Order"%>

<%
List<Order> orders = (List<Order>) request.getAttribute("orders");
%>


<style>
/* ===== ORDER BODY (COLUMN GRID) ===== */
/* ===== ORDERS PAGE ===== */
.orders-page{
    max-width:1100px;
    margin:40px auto;
    padding:20px;
    color:#e5e7eb;
}

/* ===== BACK BUTTON ===== */
.back-btn{
    background:rgba(59,130,246,0.15);
    border:1px solid #60a5fa;
    color:#bfdbfe;
    padding:8px 16px;
    border-radius:12px;
    cursor:pointer;
    font-weight:600;
    margin-bottom:18px;
    transition:.3s ease;
}

.back-btn:hover{
    background:rgba(148,163,184,0.12);
}

/* ===== TITLE ===== */
.orders-title{
    font-size:28px;
    font-weight:700;
    margin-bottom:26px;
   color: #64748b;
}

/* ===== NO ORDERS ===== */
.no-orders{
    text-align:center;
    padding:40px;
    border-radius:18px;
    background:rgba(15,23,42,0.8);
    border:1px solid rgba(148,163,184,0.15);
    color:#94a3b8;
}

/* ===== ORDER CARD ===== */
.order-card{
    background:rgba(15,23,42,0.85);
    backdrop-filter:blur(18px);
    border-radius:22px;
    padding:24px;
    margin-bottom:22px;
    border:1px solid rgba(148,163,184,0.15);
    box-shadow:0 30px 70px rgba(0,0,0,0.6);
}

/* ===== ORDER HEADER ===== */
.order-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:18px;
}

.order-id{
    font-weight:700;
    font-size:16px;
    color:#f8fafc;
}

.order-date{
    font-size:13px;
    color:#94a3b8;
}

/* ===== ORDER BODY (COLUMN GRID) ===== */
.order-body{
    display:grid;
    grid-template-columns:1fr 1fr 1fr 2fr;
    gap:16px;
    margin-top:14px;
    font-size:14px;
}

/* Column box */
.order-col,
.order-body > div{
    background:rgba(2,6,23,0.7);
    padding:12px 14px;
    border-radius:12px;
    border:1px solid rgba(148,163,184,0.15);
}

/* Label */
.label{
    font-size:12px;
    color:#94a3b8;
    margin-bottom:6px;
    text-transform:uppercase;
    letter-spacing:0.04em;
}

/* Value */
.value{
    font-weight:600;
    color:#e5e7eb;
    word-break:break-word;
}

/* ===== STATUS BADGES ===== */
.status{
    display:inline-block;
    padding:6px 12px;
    border-radius:999px;
    font-size:12px;
    font-weight:700;
}

/* Pending */
.status.Pending{
    background:rgba(251,191,36,0.15);
    color:#fbbf24;
}

/* Delivered */
.status.Delivered{
    background:rgba(34,197,94,0.15);
    color:#22c55e;
}

/* Cancelled */
.status.Cancelled{
    background:rgba(239,68,68,0.15);
    color:#ef4444;
}

/* Other */
.status.Other{
    background:rgba(148,163,184,0.15);
    color:#94a3b8;
}

/* ===== RESPONSIVE ===== */
@media(max-width:768px){
    .order-body{
        grid-template-columns:1fr 1fr;
    }
}


</style>
<div class="orders-page">

	<button class="back-btn" onclick="window.history.back();">←
		Back</button>

	<div class="orders-title">📦 My Orders</div>

	<%
	if (orders == null || orders.isEmpty()) {
	%>
	<div class="no-orders">You have not placed any orders yet.</div>
	<%
	} else {
	for (Order o : orders) {
		String status = o.getStatus();
		String statusClass = status.equalsIgnoreCase("Pending") ? "Pending"
		: status.equalsIgnoreCase("Delivered") ? "Delivered"
				: status.equalsIgnoreCase("Cancelled") ? "Cancelled" : "Other";
	%>

	<div class="order-card">

		<div class="order-header">
			<div class="order-id">
				Order #<%=o.getId()%></div>
			<div class="order-date">
				<%=new java.text.SimpleDateFormat("dd MMM yyyy").format(o.getOrderDate())%>
			</div>
		</div>

		<div class="order-body">
			<div>
				<div class="label">Total Amount</div>
				<div class="value">
					₹
					<%=o.getTotalAmount()%></div>
			</div>

			<div>
				<div class="label">Status</div>
				<div class="status <%=statusClass%>">
					<%=o.getStatus()%>
				</div>
			</div>

			<div>
				<div class="label">Payment</div>
				<div class="value"><%=o.getPaymentMethod()%></div>
			</div>

			<div>
				<div class="label">Delivery Address</div>
				<div class="value"><%=o.getAddress()%></div>
			</div>
		</div>

	</div>

	<%
	}
	}
	%>

</div>
