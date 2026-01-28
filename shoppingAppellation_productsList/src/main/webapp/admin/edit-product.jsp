<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ProductDAO, model.Product" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
%>

<%@ include file="include/header.jsp"%>

<style>
/* ===== PAGE LAYOUT ===== */
.content-area {
    width: 95%;
    max-width: 1200px;
    margin: 30px auto;
    font-family: 'Segoe UI', Arial, sans-serif;
}

.page-title {
    font-size: 26px;
    font-weight: 600;
    margin-bottom: 20px;
    color: #1f2937;
}

/* ===== EDIT LAYOUT ===== */
.edit-layout {
    display: flex;
    gap: 25px;
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

/* ===== LEFT IMAGE PANEL ===== */
.image-panel {
    width: 30%;
    background: #f9fafb;
    padding: 20px;
    border-radius: 10px;
}

.image-panel h4 {
    margin-bottom: 15px;
    font-size: 18px;
    color: #374151;
}

.img-row {
    margin-bottom: 15px;
    text-align: center;
}

.img-row img {
    width: 100%;
    max-height: 180px;
    object-fit: contain;
    border-radius: 8px;
    border: 1px solid #e5e7eb;
    margin-bottom: 8px;
}

.img-row input[type="file"] {
    width: 100%;
    font-size: 14px;
}

/* ===== RIGHT FORM PANEL ===== */
.form-panel {
    width: 70%;
}

.field {
    margin-bottom: 15px;
}

.field label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 6px;
    color: #374151;
}

.field input,
.field textarea {
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid #d1d5db;
    font-size: 14px;
    outline: none;
    transition: border 0.2s, box-shadow 0.2s;
}

.field input:focus,
.field textarea:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 2px rgba(37,99,235,0.2);
}

textarea {
    min-height: 90px;
    resize: vertical;
}

/* ===== ROWS ===== */
.row {
    display: flex;
    gap: 15px;
}

.row .field {
    flex: 1;
}

/* ===== SAVE BUTTON ===== */
.save-btn {
    background: linear-gradient(135deg, #2563eb, #1e40af);
    color: #ffffff;
    border: none;
    padding: 12px 30px;
    border-radius: 10px;
    font-size: 15px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
}

.save-btn:hover {
    transform: translateY(-1px);
    box-shadow: 0 8px 20px rgba(37,99,235,0.3);
}

/* ===== RESPONSIVE ===== */
@media (max-width: 900px) {
    .edit-layout {
        flex-direction: column;
    }

    .image-panel,
    .form-panel {
        width: 100%;
    }
}

</style>

<div class="content-area">

    <h2 class="page-title">Edit Product</h2>

    <form action="${pageContext.request.contextPath}/UpdateProductServlet"
          method="post"
          enctype="multipart/form-data">

        <input type="hidden" name="id" value="<%=p.getId()%>">

        <div class="edit-layout">

            <!-- LEFT : IMAGES -->
            <div class="image-panel">
                <h4>Images</h4>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage1()%>">
                    <input type="file" name="image1">
                </div>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage2()%>">
                    <input type="file" name="image2">
                </div>

                <div class="img-row">
                    <img src="../product-images/<%=p.getImage3()%>">
                    <input type="file" name="image3">
                </div>
            </div>

            <!-- RIGHT : FORM -->
            <div class="form-panel">

                <div class="field">
                    <label>Product Name</label>
                    <input type="text" name="name" value="<%=p.getName()%>" required>
                </div>

                <div class="field">
                    <label>Brand</label>
                    <input type="text" name="brand" value="<%=p.getBrand()%>" required>
                </div>

                <div class="row">
                    <div class="field">
                        <label>Category</label>
                        <input type="text" name="category" value="<%=p.getCategory()%>" required>
                    </div>
                    <div class="field">
                        <label>Subcategory</label>
                        <input type="text" name="subcategory" value="<%=p.getSubcategory()%>">
                    </div>
                </div>

                <div class="row">
                    <div class="field">
                        <label>Price (₹)</label>
                        <input type="number" name="price" value="<%=p.getPrice()%>" required>
                    </div>
                    <div class="field">
                        <label>Discount (₹)</label>
                        <input type="number" name="discount_price" value="<%=p.getDiscountPrice()%>">
                    </div>
                    <div class="field">
                        <label>Quantity</label>
                        <input type="number" name="quantity" value="<%=p.getQuantity()%>" required>
                    </div>
                </div>

                <div class="field">
                    <label>Description</label>
                    <textarea name="description"><%=p.getDescription()%></textarea>
                </div>

                <div class="field">
                    <label>Specifications</label>
                    <textarea name="specifications"><%=p.getSpecifications()%></textarea>
                </div>

                <button class="save-btn">Update Product</button>
            </div>

        </div>
    </form>

</div>
