<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class="bg-light">
		 <div class="container vh-100 d-flex justify-content-center align-items-center">
        <div class="card shadow p-4" style="width: 380px;">

            <h4 class="text-center mb-3">
                Inventory & Management System
            </h4>

            <p class="text-center text-muted mb-4">
                Select Role
            </p>

            <form action="RoleController" method="post">

                <div class="form-check mb-2">
                    <input class="form-check-input" type="radio" name="role" value="ADMIN" required>
                    <label class="form-check-label">Admin</label>
                </div>

                <div class="form-check mb-2">
                    <input class="form-check-input" type="radio" name="role" value="MANAGER">
                    <label class="form-check-label">Manager</label>
                </div>

                <div class="form-check mb-4">
                    <input class="form-check-input" type="radio" name="role" value="USER">
                    <label class="form-check-label">User</label>
                </div>

                <div class="d-grid">
                    <input type="submit" value="Continue" class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
                </div>

            </form>

        </div>
    </div>


	
	</body>
</html>