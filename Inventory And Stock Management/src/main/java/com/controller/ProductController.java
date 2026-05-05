package com.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.dao.ProductDAO;
import com.model.product;


@WebServlet("/ProductController")
public class ProductController extends HttpServlet {
	//private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		  String name = request.getParameter("name");
	        int quantity = Integer.parseInt(request.getParameter("quantity"));
	        double price = Double.parseDouble(request.getParameter("price"));

	        product p = new product();
	        p.setName(name);
	        p.setQuantity(quantity);
	        p.setPrice(price);

	        ProductDAO dao = new ProductDAO();
	        String status=dao.addProduct(p);
            if(status.equals("success")) {
	        response.sendRedirect("product.jsp");
	       
    } else {
    	response.sendRedirect("product.jsp");
    }

	}

}
