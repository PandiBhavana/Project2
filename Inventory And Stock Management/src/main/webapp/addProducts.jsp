<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	
		<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow mx-auto" style="max-width: 450px;">
        <div class="card-body">

            <h3 class="text-center mb-4">Add Product</h3>

            <form action="ProductController" method="post">

                <input type="hidden" name="action" value="add">

                <div class="mb-3">
                    <label class="form-label">Product Name</label>
                    <input type="text" name="name" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Quantity</label>
                    <input type="number" name="quantity" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Price</label>
                    <input type="number" step="0.01" name="price" class="form-control" required>
                </div>

                <div class="d-grid">
                    <input type="submit" value="Add Product" class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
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