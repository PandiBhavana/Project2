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
	<body class="container mt-4">

<h2 class="mb-4">Manage Products (Manager)</h2>

<%
    ProductDAO pd = new ProductDAO();
    List<product> list = pd.getAllProducts();
%>

<table class="table table-bordered table-striped">
    <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Action</th>
        </tr>
    </thead>

    <tbody>
    <% for(product p : list){ %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getPrice() %></td>
            <td><%= p.getQuantity() %></td>
            <td>
                <a href="updatequantity.jsp?id=<%=p.getId()%>&qty=<%=p.getQuantity()%>"
                   class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
                   Update Quantity
                </a>
            </td>
        </tr>
    <% } %>
    </tbody>
</table>

<a href="managerDashboard.jsp" class="btn btn-secondary">
    Back to Dashboard
</a>

</body>
		
</html>