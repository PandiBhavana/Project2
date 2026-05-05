<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class="container mt-5">

<h2>Update Product Quantity</h2>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    int qty = Integer.parseInt(request.getParameter("qty"));
%>

<form action="UpdateStockController" method="post" class="mt-4">

    <input type="hidden" name="id" value="<%=id%>">

    <div class="mb-3">
        <label class="form-label">New Quantity</label>
        <input type="number" name="quantity"
               class="form-control"
               value="<%=qty%>" required>
    </div>

    <button type="submit" class="btn btn-success">
        Update
    </button>

    <a href="managerManageProducts.jsp"
       class="btn btn-secondary ms-2">
       Cancel
    </a>

</form>

</body>
</html>