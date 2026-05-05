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
    String role = (String) session.getAttribute("role");
%>

<div class="container mt-5">

    <div class="card shadow">
        <div class="card-body">

            <h2 class="text-center mb-4">Product Management</h2>

            <!-- Add Product Button -->
            <div class="text-end mb-3">
                <a href="addProducts.jsp" class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
                    Add Product
                </a>
            </div>

            <hr>

            <!-- VIEW PRODUCTS -->
            <h4 class="mb-3">Product List</h4>

            <%
                ProductDAO pd = new ProductDAO();
                List<product> list = pd.getAllProducts();
            %>

            <div class="table-responsive">
                <table class="table table-bordered table-hover text-center align-middle">

                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Quantity</th>
                            <th>Price</th>
                            <th>Edit</th>
                            <th>Delete</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% for (product p : list) { %>
                        <tr>
                            <td><%= p.getId() %></td>
                            <td><%= p.getName() %></td>
                            <td><%= p.getQuantity() %></td>
                            <td><%= p.getPrice() %></td>
                            <td>
                                <a href="editProduct.jsp?u=<%=p.getName()%>"
                                   class="btn btn-sm btn-warning">
                                    Edit
                                </a>
                            </td>
                            <td>
                                <a href="DeleteController?u=<%=p.getName()%>"
                                   class="btn btn-sm btn-danger">
                                    Delete
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>

                </table>
            </div>

            <!-- Back to Dashboard -->
            <div class="mt-4 text-center">
                <%
                    if ("ADMIN".equals(role)) {
                %>
                    <a href="adminDashboard.jsp" class="btn btn-secondary">
                        Back to Admin Dashboard
                    </a>
                <%
                    } else if ("MANAGER".equals(role)) {
                %>
                    <a href="managerDashboard.jsp" class="btn btn-secondary">
                        Back to Manager Dashboard
                    </a>
                <%
                    }
                %>
            </div>

        </div>
    </div>

</div>

</body>
	   
    </html>