<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ include file="include/header.jsp" %>

<style>
/* ===== GLOBAL RESET ===== */
* {
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, sans-serif;
}

/* ===== BACKGROUND ===== */
.register-page {
    min-height: calc(100vh - 120px);
    display: flex;
    align-items: center;
    justify-content: center;
    background: radial-gradient(circle at top, #1e3a8a, #020617);
    padding: 20px;
}

/* ===== GLASS CARD ===== */
.register-card {
    width: 100%;
    max-width: 460px;
    background: rgba(255, 255, 255, 0.12);
    backdrop-filter: blur(18px);
    border-radius: 20px;
    padding: 34px 30px;
    box-shadow: 0 40px 80px rgba(0,0,0,0.5);
    color: #fff;
    animation: fadeUp 0.6s ease;
}

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(25px); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ===== TITLE ===== */
.register-title {
    text-align: center;
    font-size: 26px;
    font-weight: 700;
    margin-bottom: 22px;
}

/* ===== ALERT ===== */
.register-alert {
    background: rgba(56, 189, 248, 0.25);
    color: #e0f2fe;
    padding: 12px;
    border-radius: 10px;
    text-align: center;
    margin-bottom: 18px;
    font-size: 14px;
}

/* ===== FORM GROUP ===== */
.form-group {
    position: relative;
    margin-bottom: 18px;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 14px 14px;
    background: rgba(255,255,255,0.15);
    border: 1px solid rgba(255,255,255,0.25);
    border-radius: 12px;
    font-size: 15px;
    color: #fff;
    outline: none;
    transition: 0.25s ease;
}

.form-group textarea {
    resize: none;
}

.form-group input:focus,
.form-group textarea:focus {
    border-color: #60a5fa;
    background: rgba(255,255,255,0.22);
}

/* ===== FLOATING LABEL ===== */
.form-group label {
    position: absolute;
    top: 50%;
    left: 14px;
    transform: translateY(-50%);
    font-size: 14px;
    color: #cbd5f5;
    pointer-events: none;
    transition: 0.25s ease;
    background: transparent;
}

.form-group textarea + label {
    top: 18px;
    transform: none;
}

.form-group input:focus + label,
.form-group input:not(:placeholder-shown) + label,
.form-group textarea:focus + label,
.form-group textarea:not(:placeholder-shown) + label {
    top: -8px;
    font-size: 12px;
    color: #93c5fd;
    background: #020617;
    padding: 0 6px;
    border-radius: 6px;
}

/* ===== BUTTON ===== */
.register-btn {
    width: 100%;
    padding: 14px;
    background: linear-gradient(90deg, #3b82f6, #2563eb);
    border: none;
    border-radius: 14px;
    font-size: 16px;
    font-weight: 600;
    color: #fff;
    cursor: pointer;
    margin-top: 10px;
    transition: 0.3s ease;
}

.register-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 18px 35px rgba(59,130,246,0.6);
}

/* ===== FOOTER ===== */
.register-footer {
    margin-top: 22px;
    text-align: center;
    font-size: 14px;
    color: #cbd5f5;
}

.register-footer a {
    color: #93c5fd;
    font-weight: 600;
    text-decoration: none;
}

.register-footer a:hover {
    text-decoration: underline;
}
</style>

<div class="register-page">

    <div class="register-card">

        <div class="register-title">Create Your Account</div>

        <!-- MESSAGE -->
        <%
            String msg = request.getParameter("msg");
            if(msg != null){
        %>
            <div class="register-alert"><%= msg %></div>
        <% } %>

        <!-- FORM (LOGIC SAME) -->
        <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">

            <div class="form-group">
                <input type="text" name="name" required placeholder=" ">
                <label>Full Name</label>
            </div>

            <div class="form-group">
                <input type="email" name="email" required placeholder=" ">
                <label>Email Address</label>
            </div>

            <div class="form-group">
                <input type="password" name="password" required placeholder=" ">
                <label>Password</label>
            </div>

            <div class="form-group">
                <input type="text" name="phone" required placeholder=" ">
                <label>Phone Number</label>
            </div>

            <div class="form-group">
                <textarea name="address" rows="2" placeholder=" "></textarea>
                <label>Address (Optional)</label>
            </div>

            <button type="submit" class="register-btn">
                Create Account
            </button>

        </form>

        <div class="register-footer">
            Already have an account?
            <a href="login.jsp">Login</a>
        </div>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
