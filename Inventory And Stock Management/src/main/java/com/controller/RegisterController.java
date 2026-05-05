package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.UserDAO;
import com.model.user;


@WebServlet("/RegisterController")
public class RegisterController extends HttpServlet {
	//private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Register Data: " + name + " : " + email);

        
         user u= new user();
        u.setName(name);
        u.setEmail(email);
        u.setPassword(password);
        u.setRole("USER");

      
        UserDAO dao = new UserDAO();
        String status = dao.registerUser(u);

        // 4. Navigation
        if (status.equals("success")){
            System.out.println("Registration successful");
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
        } else {
            System.out.println("Registration failed");
            RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
        }
    }
	}


