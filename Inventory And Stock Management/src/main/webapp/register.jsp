<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class=""bg-light>
		<div class="container vh-100 d-flex justify-content-center align-items-center">
        <div class="card shadow p-4" style="width: 420px;">

            <h4 class="text-center mb-3">User Registration</h4>

            <p class="text-center mb-4">
                Existing user?
                <a href="./login.jsp" class="text-decoration-none fw-semibold">Login</a>
            </p>

            <form action="RegisterController" method="post">

                <div class="mb-3">
                    <label class="form-label">Name</label>
                    <input 
                        type="text" 
                        name="name" 
                        class="form-control" 
                        placeholder="Enter your name"
                        required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input 
                        type="email" 
                        name="email" 
                        class="form-control" 
                        placeholder="Enter your email"
                        required>
                </div>

                <div class="mb-4">
                    <label class="form-label">Password</label>
                    <input 
                        type="password" 
                        name="password" 
                        class="form-control" 
                        placeholder="Create a password"
                        required>
                </div>

                <div class="d-grid">
                    <input 
                        type="submit" 
                        value="Register" 
                        class="btn btn-primary btn-lg" style="background-color:#0b3d91; border-color:#0b3d91;">
                </div>

            </form>

        </div>
    </div>
		
	</body>
</html>