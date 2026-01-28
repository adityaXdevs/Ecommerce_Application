<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="include/header.jsp" %>
<%@ page import="dao.UserDAO, model.User"%>

<style>
/* ===== PAGE ===== */
.add-user-wrapper {
    display: flex;
    justify-content: center;     /* CENTER horizontally */
    padding: 30px;
}

/* ===== CARD ===== */
.add-user-card {
    width: 100%;
    max-width: 650px;            /* SAME GAP left & right */
    background: #ffffff;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.08);
}


/* ===== TITLE ===== */
.add-user-title {
    font-size: 24px;
    font-weight: 600;
    color: #1e293b;
}

.add-user-subtitle {
    font-size: 14px;
    color: #64748b;
    margin-bottom: 20px;
}

/* ===== FORM GRID ===== */
.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.form-grid .full {
    grid-column: 1 / -1;
}

/* ===== LABEL ===== */
.form-label {
    font-size: 13px;
    font-weight: 600;
    color: #334155;
    margin-bottom: 5px;
    display: block;
}

/* ===== INPUT ===== */
.form-control,
.form-select {
    width: 100%;
    padding: 9px 12px;
    border-radius: 8px;
    border: 1px solid #cbd5e1;
    font-size: 14px;
}

.form-control:focus,
.form-select:focus {
    outline: none;
    border-color: #38bdf8;
    box-shadow: 0 0 0 2px rgba(56,189,248,0.3);
}

/* ===== BUTTON ===== */
.add-user-actions {
    margin-top: 22px;
    text-align: right;
}

.btn-primary {
    background: #38bdf8;
    color: #fff;
    padding: 10px 22px;
    border-radius: 8px;
    border: none;
    font-size: 14px;
    cursor: pointer;
}

.btn-primary:hover {
    background: #0ea5e9;
}

/* ===== MOBILE ===== */
@media (max-width: 768px) {
    .add-user-wrapper {
        margin-left: 0;
        padding: 15px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .add-user-actions {
        text-align: center;
    }

    .btn-primary {
        width: 100%;
    }
}

</style>
<div class="add-user-wrapper">

    <div class="add-user-card">

        <div class="add-user-title">Add New User</div>
        <div class="add-user-subtitle">
            Create a customer or admin account
        </div>

        <form action="../AddUserServlet" method="post">

            <div class="form-grid">

                <div>
                    <label class="form-label">Full Name *</label>
                    <input type="text" name="name" class="form-control"
                           placeholder="Enter full name" required>
                </div>

                <div>
                    <label class="form-label">Email *</label>
                    <input type="email" name="email" class="form-control"
                           placeholder="Enter email" required>
                </div>

                <div>
                    <label class="form-label">Password *</label>
                    <input type="password" name="password" class="form-control"
                           placeholder="Enter password" required>
                </div>

                <div>
                    <label class="form-label">Phone</label>
                    <input type="text" name="phone" class="form-control"
                           placeholder="Enter phone number">
                </div>

                <div class="full">
                    <label class="form-label">Role *</label>
                    <select name="role" class="form-select">
                        <option value="USER">Customer</option>
                        <option value="ADMIN">Admin</option>
                    </select>
                </div>

            </div>

            <div class="add-user-actions">
                <button type="submit" class="btn btn-primary">
                    Add User
                </button>
            </div>

        </form>

    </div>

</div>

<%@ include file="include/footer.jsp" %>
