<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ include file="include/header.jsp"%>

<style>
/* ===== GLOBAL ===== */
* {
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, sans-serif;
}

/* ===== PAGE BACKGROUND ===== */
.success-page {
    min-height: calc(100vh - 120px);
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #60a5fa, #38bdf8);
    padding: 20px;
    animation: fadeInBg 1s ease;
}

@keyframes fadeInBg {
    from { opacity: 0; }
    to { opacity: 1; }
}

/* ===== GLASS CARD ===== */
.success-card {
    width: 100%;
    max-width: 520px;
    padding: 40px 36px;
    text-align: center;
    border-radius: 24px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(20px);
    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
    color: #ffffff;
    animation: fadeUp 0.6s ease forwards;
}

@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* ===== ICON ===== */
.success-icon {
    width: 100px;
    height: 100px;
    margin: 0 auto 24px;
    border-radius: 50%;
    background: linear-gradient(135deg, #22c55e, #16a34a);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 48px;
    font-weight: bold;
    box-shadow: 0 12px 30px rgba(34, 197, 94, 0.5);
}

/* ===== TITLE ===== */
.success-title {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 14px;
    color: #ffffff;
    text-shadow: 0 2px 6px rgba(0,0,0,0.3);
}

/* ===== MESSAGE ===== */
.success-msg {
    font-size: 16px;
    color: #e0f2fe;
    margin-bottom: 36px;
    line-height: 1.7;
}

/* ===== ACTIONS ===== */
.actions {
    display: flex;
    justify-content: center;
    gap: 20px;
    flex-wrap: wrap;
}

/* ===== PRIMARY BUTTON ===== */
.primary-btn {
    padding: 14px 32px;
    background: linear-gradient(90deg, #22c55e, #16a34a);
    color: #fff;
    border-radius: 16px;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
    box-shadow: 0 8px 20px rgba(34, 197, 94, 0.45);
}

.primary-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 28px rgba(34, 197, 94, 0.55);
}

/* ===== SECONDARY BUTTON ===== */
.secondary-btn {
    padding: 14px 32px;
    border: 2px solid rgba(255, 255, 255, 0.6);
    border-radius: 16px;
    color: #fff;
    font-weight: 600;
    text-decoration: none;
    transition: all 0.3s ease;
}

.secondary-btn:hover {
    background: rgba(255, 255, 255, 0.2);
    transform: translateY(-2px);
}

/* ===== RESPONSIVE ===== */
@media (max-width: 480px) {
    .success-card {
        padding: 28px 24px;
    }

    .success-title {
        font-size: 24px;
    }

    .success-msg {
        font-size: 14px;
        margin-bottom: 28px;
    }

    .primary-btn, .secondary-btn {
        width: 100%;
        text-align: center;
    }
}
</style>

<div class="success-page">
    <div class="success-card">
        <div class="success-icon">✓</div>

        <div class="success-title">Order Placed Successfully!</div>

        <div class="success-msg">
            Thank you for shopping with us 🎉<br>
            Your order has been confirmed and is being prepared.
        </div>

        <div class="actions">
            <a href="<%=request.getContextPath()%>/user/myorders" class="primary-btn">
                View My Orders
            </a>
            <a href="<%=request.getContextPath()%>/user/index.jsp" class="secondary-btn">
                Continue Shopping
            </a>
        </div>
    </div>
</div>
