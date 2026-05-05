package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.ProductDAO;
import com.model.product;


@WebServlet("/UpdateStockController")
public class UpdateStockController extends HttpServlet {
	//private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id = Integer.parseInt(request.getParameter("id"));
		int quantity = Integer.parseInt(request.getParameter("quantity"));
         product p=new product();
         p.setId(id);
         p.setQuantity(quantity);
		ProductDAO dao = new ProductDAO();
		String status=dao.updateQuantity(id,quantity);
       if(status.equals("success")) {
		RequestDispatcher rd =
		    request.getRequestDispatcher("manageProducts.jsp");
		rd.forward(request, response);
	}
	}
}
