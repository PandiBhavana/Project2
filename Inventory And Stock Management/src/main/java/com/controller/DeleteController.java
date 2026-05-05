package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.ProductDAO;


@WebServlet("/DeleteController")
public class DeleteController extends HttpServlet {
	//private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		System.out.println("hello");
		String name=request.getParameter("u");
		ProductDAO pd=new ProductDAO();
		String status=pd.delete(name);
		if(status.equals("success")) {
			response.sendRedirect("product.jsp");
		} else {
				response.sendRedirect("product.jsp");
			}
		}
	}


