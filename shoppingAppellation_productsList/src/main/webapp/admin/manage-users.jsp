<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, dao.UserDAO, model.User" %>

<%@ include file="include/header.jsp"%>


<%
    UserDAO dao = new UserDAO();
    List<User> users = dao.getAllUsers();
%>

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

/* ================= MAIN ================= */
.main-content {
    margin-left: 240px;
    padding: 26px;
    background: var(--bg);
    min-height: 100vh;
}

/* ================= PAGE HEADER ================= */
.page-header {
    margin-bottom: 18px;
}

.page-header h2 {
    font-size: 26px;
    font-weight: 600;
    color: var(--text);
}

/* ================= CARD ================= */
.card {
    background: var(--card);
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
    padding: 18px;
}

/* ================= TABLE ================= */
.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

thead {
    background: #f1f5f9;
}

th {
    text-align: left;
    padding: 12px 14px;
    font-size: 14px;
    font-weight: 600;
    color: var(--text);
    border-bottom: 1px solid var(--border);
}

td {
    padding: 12px 14px;
    font-size: 14px;
    color: var(--text);
    border-bottom: 1px solid var(--border);
    vertical-align: middle;
}

tbody tr:hover {
    background: #f8fafc;
}

/* ================= STATUS ================= */
.status {
    padding: 4px 12px;
    border-radius: 999px;
    font-size: 12px;
    font-weight: 600;
}

.status.active {
    background: #dcfce7;
    color: #166534;
}

.status.inactive {
    background: #fee2e2;
    color: #991b1b;
}

/* ================= ACTIONS ================= */
.actions {
    display: flex;
    gap: 8px;
    flex-wrap: wrap;
}

.btn {
    padding: 6px 14px;
    font-size: 13px;
    font-weight: 600;
    border-radius: 10px;
    text-decoration: none;
    cursor: pointer;
    transition: 0.2s ease;
    border: none;
}

/* Edit */
.btn-edit {
    background: var(--warning);
    color: #000;
}
.btn-edit:hover {
    background: #eab308;
}

/* Block / Activate */
.btn-toggle {
    background: var(--primary);
    color: #fff;
}
.btn-toggle:hover {
    background: #1d4ed8;
}

/* Delete */
.btn-delete {
    background: var(--danger);
    color: #fff;
}
.btn-delete:hover {
    background: #b91c1c;
}

/* ================= RESPONSIVE ================= */
@media (max-width: 768px) {
    .main-content {
        margin-left: 0;
        padding: 16px;
    }

    .actions {
        flex-direction: column;
        align-items: stretch;
    }

    .btn {
        width: 100%;
        text-align: center;
    }
}

</style>
<div class="main-content">

    <div class="page-header">
        <h2>Manage Users</h2>
    </div>

    <div class="card">
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                <% for(User u : users) {
                    boolean active = "Active".equalsIgnoreCase(u.getStatus());
                %>
                    <tr>
                        <td><%= u.getName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getPhone() %></td>
                        <td><%= u.getRole() %></td>

                        <td>
                            <span class="status <%= active ? "active" : "inactive" %>">
                                <%= active ? "Active" : "Inactive" %>
                            </span>
                        </td>

                        <td>
                            <div class="actions">
                                <a href="edit-user.jsp?id=<%=u.getId()%>" class="btn btn-edit">
                                    Edit
                                </a>

                                <a href="../ToggleUserStatus?id=<%=u.getId()%>&status=<%= active ? "Blocked" : "Active" %>"
                                   class="btn btn-toggle">
                                    <%= active ? "Block" : "Activate" %>
                                </a>

                                <a href="../DeleteUser?id=<%=u.getId()%>"
                                   onclick="return confirm('Delete user?');"
                                   class="btn btn-delete">
                                    Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>

</div>

<%@ include file="include/footer.jsp"%>
