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

            <h4 class="text-center mb-4">Login</h4>

            <form action="LoginController" method="post">

                <!-- Keep role hidden -->
                <input type="hidden" name="role" value="${role}">

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input 
                        type="email" 
                        name="email" 
                        class="form-control" 
                        placeholder="Enter email"
                        required>
                </div>

                <div class="mb-4">
                    <label class="form-label">Password</label>
                    <input 
                        type="password" 
                        name="password" 
                        class="form-control" 
                        placeholder="Enter password"
                        required>
                </div>

                <div class="d-grid">
                    <input 
                        type="submit" 
                        value="Login" 
                        class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
                </div>

            </form>

        </div>
    </div>
		
	</body>
</html>