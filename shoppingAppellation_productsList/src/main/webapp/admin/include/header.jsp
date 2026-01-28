<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	background: #f8fafc;
}

/* ================= TOP BAR ================= */
.topbar {
	height: 60px;
	background: linear-gradient(90deg, #1e293b, #0f172a);
	color: #fff;
	display: flex;
	align-items: center;
	padding: 0 20px;
	position: fixed;
	top: 0;
	width: 100%;
	z-index: 1000;
}

.topbar .logo {
	font-size: 20px;
	font-weight: bold;
}

/* ================= MENU HEADER ================= */
.menu-header {
	margin-top: 60px;
	background: #ffffff;
	padding: 14px 20px;
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
	border-bottom: 1px solid #e5e7eb;
}

/* MENU BUTTONS */
.menu-link {
	display: flex;
	align-items: center;
	gap: 8px;
	padding: 10px 14px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: 600;
	color: #1f2937;
	background: #f1f5f9;
	transition: 0.3s;
}

.menu-link:hover {
	background: #2563eb;
	color: #fff;
}

.menu-link.active {
	background: #2563eb;
	color: #fff;
}

.menu-link.logout {
	background: #fee2e2;
	color: #b91c1c;
}

.menu-link.logout:hover {
	background: #dc2626;
	color: #fff;
}

/* ================= CONTENT ================= */
.content-area {
	padding: 30px;
}
</style>
</head>

<body>

	<!-- TOP BAR -->
	<div class="topbar">
		<div class="logo">Admin Panel</div>
	</div>

	<!-- MENU HEADER -->
	<div class="menu-header">

		<a href="dashboard.jsp" class="menu-link active"> <i
			class="fa-solid fa-gauge-high"></i> Main Dashboard
		</a> <a href="add-product.jsp" class="menu-link"> <i
			class="fa-solid fa-plus"></i> Add Product
		</a> <a href="manage-products.jsp" class="menu-link"> <i
			class="fa-solid fa-box"></i> Manage Products
		</a> <a href="add-user.jsp" class="menu-link"> <i
			class="fa-solid fa-user-plus"></i> Add User
		</a> <a href="manage-users.jsp" class="menu-link"> <i
			class="fa-solid fa-users"></i> Manage Users
		</a> <a href="manage-orders.jsp" class="menu-link"> <i
			class="fa-solid fa-cart-shopping"></i> Orders
		</a> <a href="<%=request.getContextPath()%>/logout"
			class="menu-link logout"> <i
			class="fa-solid fa-right-from-bracket"></i> Logout
		</a> <a href="<%=request.getContextPath()%>/" class="menu-link logout">
		<i
			class="fa-solid fa-right-from-bracket"></i> AppLogin
		</a>


	</div>

	<!-- MAIN CONTENT -->
	<div class="content-area">
		<!-- Your page content here -->
	</div>

</body>
</html>
