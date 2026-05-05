<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*,com.dao.ProductDAO, com.model.product" %>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class="bg-light">

<%
    product p = null;
    ProductDAO pd = new ProductDAO();
    p = pd.getProductsByName(request.getParameter("u"));
%>

<div class="container mt-5">

    <div class="card shadow mx-auto" style="max-width: 450px;">
        <div class="card-body">

            <h3 class="text-center mb-4">Edit Product</h3>

            <form method="post" action="EditController">

                <div class="mb-3">
                    <label class="form-label">Product Name</label>
                    <input type="text" name="name"
                           class="form-control"
                           value="<%= p.getName() %>" readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">Quantity</label>
                    <input type="number" name="quantity"
                           class="form-control"
                           value="<%= p.getQuantity() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Price</label>
                    <input type="number" step="0.01" name="price"
                           class="form-control"
                           value="<%= p.getPrice() %>" required>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-success">
                        Update Product
                    </button>
                </div>

            </form>

            <div class="text-center mt-3">
                <a href="product.jsp" class="text-decoration-none">
                    ← Back to Product Management
                </a>
            </div>

        </div>
    </div>

</div>

</body>
</html>