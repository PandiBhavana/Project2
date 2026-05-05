package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;


import com.model.product;
import com.utility.DBconnection;


public class ProductDAO implements ProductDAOInterface {
	static Connection con = null;
	product p=new product();
	public List<product> getAllProducts() {
        List<product> list = new ArrayList<>();
        try {
        	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
            
            PreparedStatement ps = con.prepareStatement("select * from products");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                product p=new product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                
                p.setPrice(rs.getDouble("price"));
                p.setQuantity(rs.getInt("quantity"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
}
	public String addProduct(product p) {
        String status = "fail";
        try {
        	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
            String sql = "INSERT INTO products(name, price, quantity) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, p.getName());
            ps.setDouble(2, p.getPrice());
            ps.setInt(3, p.getQuantity());

            int n = ps.executeUpdate();
            if(n>0) {
            	status="success";
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
	@Override
	public List<product> getproductsForUser() {
		List<product> list = new ArrayList<>();
        try {
        	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
            
            PreparedStatement ps = con.prepareStatement("select name,price from products");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                product p=new product();
                
                p.setName(rs.getString("name"));
                
                p.setPrice(rs.getDouble("price"));
                
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
		return list;
	}
	@Override
	public int getTotalProducts() {
		int count = 0;
	    try {
	    	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM products");
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            count = rs.getInt(1);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return count;
	}
	@Override
	public int getTotalStock() {
		int total = 0;
	    try {
	    	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT SUM(quantity) FROM products");
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            total = rs.getInt(1);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return total;
	}
	@Override
	public double getInventoryValue() {
		double value = 0;
	    try {
	    	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT SUM(price * quantity) FROM products");
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            value = rs.getDouble(1);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return value;
		
	}
	@Override
	public List<product> lowStockProducts() {
		List<product> list = new ArrayList<>();

	    try {
	    	DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
	        
	        PreparedStatement ps = con.prepareStatement("SELECT name, quantity FROM products WHERE quantity < 10");
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            product p = new product();
	            p.setName(rs.getString("name"));
	            p.setQuantity(rs.getInt("quantity"));
	            list.add(p);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return list;
	}
	@Override
	public product getProductsByName(String name) {
		
		product p=new product();
		 try {
				DBconnection dbc=new DBconnection();
				con=dbc.getConnection();
				PreparedStatement ps=con.prepareStatement("select * from products where name=?");
				ps.setString(1,name);
				ResultSet rs =ps.executeQuery();
				while(rs.next()) {
					
					p.setName(rs.getString("name"));
					p.setQuantity(rs.getInt("quantity"));
					p.setPrice(rs.getDouble("price"));
					
				}
			}
			catch(Exception e) {
				System.out.println(e);
			}
		 return p;
		
	}
	@Override
	public String updateProduct(product p) {
		 String status="fail";
		 try {
				DBconnection dbc=new DBconnection();
				con=dbc.getConnection();
				PreparedStatement ps=con.prepareStatement("update products set  quantity=?, price=? where name=?");
				ps.setInt(1,p.getQuantity());
				ps.setDouble(2,p.getPrice());
				ps.setString(3,p.getName());
				
				int n=ps.executeUpdate();
				if(n>0) {
					status="success";
				}
		 }
		
		catch(Exception e) {
			System.out.println(e);
		}
		return status;
	}
	@Override
	public String delete(String name) {
		String status="fail";
		try {
			DBconnection dbc=new DBconnection();
			con=dbc.getConnection();
			PreparedStatement ps=con.prepareStatement("delete from products where name=?");
			ps.setString(1,name);
			int n=ps.executeUpdate();
			if(n>0) {
				status="success";
			}
		}
		catch(Exception e) {
			System.out.println(e);
		}
		return status;
	}
	@Override
	public String updateQuantity(int id,int quantity) {
		

		    String status = "fail";

		    try {
		        
		    	DBconnection dbc=new DBconnection();
				con=dbc.getConnection();
		        
		        PreparedStatement ps = con.prepareStatement("UPDATE products SET quantity=? WHERE id=?");

		        ps.setInt(1, quantity);
		        ps.setInt(2, id);

		        int rows = ps.executeUpdate();

		        if (rows > 0) {
		            status = "success";
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return status;
		
	}
	
}
