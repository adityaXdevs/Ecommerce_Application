<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Capture parameters safely
    String fullname = request.getParameter("fullname");
    String phone = request.getParameter("phone");
    String address = request.getParameter("address");

    // Build redirect URL
    String redirectUrl = "../place-order?fullname=" + fullname
            + "&phone=" + phone
            + "&address=" + address
            + "&payment=COD";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Placing Your Order...</title>
<style>
/* ===== PAGE BACKGROUND ===== */
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #2563eb, #3b82f6);
    display: flex;
    justify-content: center;
    align-items: center;
    color: white;
}

/* ===== CARD ===== */
.order-card {
    background: rgba(255, 255, 255, 0.1);
    padding: 40px 60px;
    border-radius: 16px;
    text-align: center;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    animation: fadeIn 1s ease;
}

/* ===== LOADER ===== */
.loader {
    border: 6px solid rgba(255, 255, 255, 0.3);
    border-top: 6px solid white;
    border-radius: 50%;
    width: 50px;
    height: 50px;
    margin: 20px auto;
    animation: spin 1s linear infinite;
}

/* ===== TEXT ===== */
h2 {
    margin-bottom: 10px;
    font-size: 24px;
}

p {
    font-size: 16px;
    color: #e0e7ff;
}

/* ===== ANIMATIONS ===== */
@keyframes spin {
    0% { transform: rotate(0deg);}
    100% { transform: rotate(360deg);}
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px);}
    to { opacity: 1; transform: translateY(0);}
}
</style>

<script>
// Redirect after short delay so user sees the loader
setTimeout(function() {
    window.location.href = "<%= redirectUrl %>";
}, 1500); // 1.5 seconds
</script>

</head>
<body>

<div class="order-card">
    <h2>Placing Your Order...</h2>
    <div class="loader"></div>
    <p>Please wait while we process your Cash on Delivery order.</p>
</div>

</body>
</html>
