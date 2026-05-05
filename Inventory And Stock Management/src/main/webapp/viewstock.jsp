<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <%@ page import="java.util.*,com.dao.ProductDAO, com.model.product" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class="bg-light">

<%
    ProductDAO pd = new ProductDAO();
    List<product> list = pd.getAllProducts();
%>

<div class="container mt-5">

    <div class="card shadow mx-auto" style="max-width: 800px;">
        <div class="card-body">

            <h3 class="text-center mb-4">Stock Details</h3>

            <table class="table table-bordered table-striped text-center">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Product Name</th>
                        <th>Quantity</th>
                        <th>Price</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (product p : list) { %>
                    <tr>
                        <td><%= p.getId() %></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getQuantity() %></td>
                        <td>₹ <%= p.getPrice() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="text-center mt-3">
                <a href="managerDashboard.jsp" class="btn btn-secondary">
                    ← Back to Dashboard
                </a>
            </div>

        </div>
    </div>

</div>
	
	</body>
</html>