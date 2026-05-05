package com.dao;

import java.util.List;

import com.model.product;

public interface ProductDAOInterface {
	public List<product> getAllProducts();
	public String addProduct(product p);
	public List<product> getproductsForUser();
	public int getTotalProducts();
	public int getTotalStock();
	public double getInventoryValue();
	public List<product> lowStockProducts();
	public product getProductsByName(String name);
	public String updateProduct(product p);
	public String delete(String name);
	public String updateQuantity(int id,int quantity);
}
