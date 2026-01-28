<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Integer userId = (Integer) session.getAttribute("userId");
String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shoppeee</title>

<!-- Font Awesome Icons -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>
/* ---------- GLOBAL ---------- */
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: 'Segoe UI', Arial, sans-serif;
  background: #f9fafb;
  padding-top: 80px; /* space for fixed header */
}

/* ---------- HEADER ---------- */
.header {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  z-index: 1000;
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 30px;
  background: linear-gradient(90deg, #1e293b, #0f172a);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.25);
}

/* LOGO */
.logo a {
  color: #ffffff;
  text-decoration: none;
  font-size: 26px;
  font-weight: bold;
  letter-spacing: 1px;
  transition: color 0.3s ease;
}

.logo a:hover {
  color: #38bdf8;
}

/* NAV RIGHT */
.nav-right {
  display: flex;
  align-items: center;
  gap: 20px;
  flex-wrap: wrap;
}

/* NAV LINKS */
.nav-link {
  color: #e5e7eb;
  text-decoration: none;
  font-size: 16px;
  transition: color 0.3s ease;
}

.nav-link:hover {
  color: #38bdf8;
}

/* CART BUTTON */
.cart-btn {
  background: linear-gradient(135deg, #38bdf8, #0ea5e9);
  color: #fff;
  padding: 10px 18px;
  border-radius: 8px;
  font-weight: bold;
  text-decoration: none;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.cart-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 15px rgba(14, 165, 233, 0.4);
}

/* ---------- DROPDOWN ---------- */
.dropdown {
  position: relative;
}

.dropdown-toggle {
  display: none;
}

.dropbtn {
  background: rgba(255, 255, 255, 0.05);
  color: #e5e7eb;
  border: 1px solid rgba(255, 255, 255, 0.2);
  padding: 10px 16px;
  border-radius: 8px;
  cursor: pointer;
  font-size: 15px;
  transition: background 0.3s ease, color 0.3s ease;
}

.dropbtn:hover {
  background: rgba(56, 189, 248, 0.2);
  color: #38bdf8;
}

.dropdown-content {
  display: none;
  position: absolute;
  right: 0;
  top: calc(100% + 8px);
  min-width: 220px;
  background: rgba(15, 23, 42, 0.95);
  border-radius: 10px;
  overflow: hidden;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
  z-index: 3000;
}

.dropdown-toggle:checked + .dropbtn + .dropdown-content {
  display: block;
}

.dropdown-content a {
  color: #e5e7eb;
  padding: 12px 16px;
  text-decoration: none;
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 14px;
  transition: background 0.3s ease, color 0.3s ease;
}

.dropdown-content a:hover {
  background: rgba(56, 189, 248, 0.15);
  color: #38bdf8;
}

.dropdown-content a.danger {
  color: #f87171;
}

.dropdown-content a.danger:hover {
  background: rgba(248, 113, 113, 0.15);
  color: #f87171;
}

/* ---------- SEARCH FORM ---------- */
.search-form {
  display: flex;
  align-items: center;
  border-radius: 8px;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.3);
  background: rgba(255, 255, 255, 0.1);
  transition: 0.3s ease;
}

.search-form input[type="text"] {
  padding: 8px 12px;
  border: none;
  outline: none;
  background: transparent;
  color: #fff;
  font-size: 14px;
  width: 180px;
}

.search-form button {
  background: #38bdf8;
  border: none;
  padding: 8px 12px;
  cursor: pointer;
  color: #fff;
  transition: 0.2s ease;
}

.search-form button:hover {
  background: #0ea5e9;
}

/* ---------- RESPONSIVE ---------- */
@media (max-width: 768px) {
  .nav-right {
    gap: 12px;
  }
  .search-form input[type="text"] {
    width: 120px;
  }
  .dropbtn {
    padding: 8px 12px;
    font-size: 14px;
  }
  .cart-btn {
    padding: 8px 14px;
    font-size: 14px;
  }
}
</style>

</head>

<body>
	<!-- HEADER -->
	<div class="header">



		<!-- LOGO -->
		<div class="logo">
			<a href="${pageContext.request.contextPath}/user/index.jsp"> <i
				class=""></i> --Shoppeee__
			</a>
		</div>

		<!-- NAV RIGHT -->
		<div class="nav-right">


			<!-- HOME LINK -->


		<form action="${pageContext.request.contextPath}/user/search"
				method="get" class="search-form">
				<input type="text" name="query" placeholder="Search products..."
					required>
				<button type="submit">
					<i class="fa-solid fa-magnifying-glass"></i>
				</button>
			</form>
			<a href="${pageContext.request.contextPath}/user/index.jsp"
				class="nav-link">Home</a>

			<!-- SEARCH FORM -->

			<%
			if (userId == null) {
			%>
			<!-- NOT LOGGED IN -->
			<div class="dropdown">
				<input type="checkbox" id="accountToggle" class="dropdown-toggle">
				<label for="accountToggle" class="dropbtn"> <i
					class="fa-solid fa-user"></i> Account
				</label>
				<div class="dropdown-content">
					<a href="${pageContext.request.contextPath}/user/login.jsp"> <i
						class="fa-solid fa-right-to-bracket"></i> User Login
					</a> <a href="${pageContext.request.contextPath}/user/register.jsp">
						<i class="fa-solid fa-user-plus"></i> Register
					</a> <a href="${pageContext.request.contextPath}/admin/login.jsp">
						<i class="fa-solid fa-user-shield"></i> Admin Login
					</a>
				</div>
			</div>
			<%
			} else {
			%>
			<!-- LOGGED IN -->
			<a href="${pageContext.request.contextPath}/user/cart.jsp"
				class="cart-btn"> <i class="fa-solid fa-cart-shopping"></i> Cart
			</a>
			<div class="dropdown">
				<input type="checkbox" id="userToggle" class="dropdown-toggle">
				<label for="userToggle" class="dropbtn"> <i
					class="fa-solid fa-user-circle"></i> <%=userName%>
				</label>
				<div class="dropdown-content">
					<a href="${pageContext.request.contextPath}/user/myorders"> <i
						class="fa-solid fa-box"></i> My Orders
					</a> <a href="${pageContext.request.contextPath}/userlogout"
						class="danger"> <i class="fa-solid fa-right-from-bracket"></i>
						Logout
					</a>
				</div>
			</div>
			<%
			}
			%>

		</div>
	</div>


</html>