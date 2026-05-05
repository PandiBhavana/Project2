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


@WebServlet("/EditController")
public class EditController extends HttpServlet {
	//private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		product p=new product();
		p.setName(request.getParameter("name"));
		p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
		p.setPrice(Double.parseDouble(request.getParameter("price")));
		ProductDAO pd=new ProductDAO();
		 String status=pd.updateProduct(p);
		
			 if (status.equals("success")) {
					
					RequestDispatcher rd=request.getRequestDispatcher("product.jsp");
					rd.forward(request, response);
				} else {
					System.out.println("something went wrong!!!");
					RequestDispatcher rd=request.getRequestDispatcher("product.jsp");
					rd.forward(request, response);
				}
	}

}
