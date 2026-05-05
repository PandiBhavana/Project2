package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.dao.UserDAO;
import com.model.user;


@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
	//private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Login attempt: " + email);

        UserDAO dao = new UserDAO();
         user u = dao.login(email, password);

        if (u != null) {

            String role = u.getRole();
           
            HttpSession session = request.getSession();
            session.setAttribute("role", role);
			
            if (role.equalsIgnoreCase("ADMIN")) {
                RequestDispatcher rd =
                        request.getRequestDispatcher("adminDashboard.jsp");
                rd.forward(request, response);

            } else if (role.equalsIgnoreCase("MANAGER")) {
                RequestDispatcher rd =
                        request.getRequestDispatcher("managerDashboard.jsp");
                rd.forward(request, response);
            } else {
                RequestDispatcher rd =
                        request.getRequestDispatcher("userDashboard.jsp");
                rd.forward(request, response);
            }

        } else {
            System.out.println("Invalid credentials");
            RequestDispatcher rd =
                    request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        }

			}

}
