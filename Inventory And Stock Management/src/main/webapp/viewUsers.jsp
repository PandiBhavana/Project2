<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <%@ page import="java.util.*,com.dao.UserDAO, com.model.user" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
	</head>
	<body class="bg-light">

<%
    UserDAO ud = new UserDAO();
    List<user> list = ud.getAllUsers();
%>

<div class="container mt-5">

    <div class="card shadow mx-auto" style="max-width: 800px;">
        <div class="card-body">

            <h3 class="text-center mb-4">All Registered Users</h3>

            <table class="table table-bordered table-striped text-center">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Role</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (user u : list) { %>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><%= u.getName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td>
                            <span class="badge 
                                <%= "ADMIN".equals(u.getRole()) ? "bg-danger" :
                                     "MANAGER".equals(u.getRole()) ? "bg-warning" :
                                     "bg-success" %>">
                                <%= u.getRole() %>
                            </span>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <div class="text-center mt-3">
                <a href="adminDashboard.jsp" class="btn btn-secondary">
                    ← Back to Dashboard
                </a>
            </div>

        </div>
    </div>

</div>

</body>
</html>