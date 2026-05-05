<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <%@ page import="java.util.*, com.dao.ProductDAO, com.model.product" %>
    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
    	<title>Insert title here</title>
	</head>
	<body class="bg-light">

<%
    ProductDAO pd = new ProductDAO();

    int totalProducts = pd.getTotalProducts();
    int totalStock = pd.getTotalStock();
    double inventoryValue = pd.getInventoryValue();
    List<product> lowStockList = pd.lowStockProducts();
%>

<div class="container mt-5">

    <div class="card shadow">
        <div class="card-body">

            <h2 class="text-center mb-4">Inventory Reports</h2>

            <!-- SUMMARY -->
            <div class="row text-center mb-4">

                <div class="col-md-4 mb-3">
                    <div class="card border-primary h-100">
                        <div class="card-body">
                            <h5>Total Products</h5>
                            <h4 class="text-primary"><%= totalProducts %></h4>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-3">
                    <div class="card border-success h-100">
                        <div class="card-body">
                            <h5>Total Stock</h5>
                            <h4 class="text-success"><%= totalStock %></h4>
                        </div>
                    </div>
                </div>

                <div class="col-md-4 mb-3">
                    <div class="card border-warning h-100">
                        <div class="card-body">
                            <h5>Inventory Value</h5>
                            <h4 class="text-warning">₹ <%= inventoryValue %></h4>
                        </div>
                    </div>
                </div>

            </div>

            <!-- LOW STOCK TABLE -->
            <h4 class="mb-3">Low Stock Products</h4>

            <table class="table table-bordered table-striped text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Product Name</th>
                        <th>Quantity</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (product p : lowStockList) { %>
                    <tr>
                        <td><%= p.getName() %></td>
                        <td class="text-danger fw-bold"><%= p.getQuantity() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="text-center mt-4">
                <a href="adminDashboard.jsp" class="btn btn-secondary">
                    ← Back to Dashboard
                </a>
            </div>

        </div>
    </div>

</div>
	
	</body>
</html>