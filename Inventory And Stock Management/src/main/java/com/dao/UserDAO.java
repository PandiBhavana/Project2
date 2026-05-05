package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.user;
import com.utility.DBconnection;

public class UserDAO implements userDAOInterface{
	user u=new user();
	static Connection con = null;
	String status = "fail";

	public String registerUser(user u) {
		
		try {
			DBconnection dbc = new DBconnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement("insert into users(name,email,password,role) values(?,?,?,?)");
			ps.setString(1, u.getName());
			ps.setString(2, u.getEmail());
			ps.setString(3, u.getPassword());
			ps.setString(4, u.getRole());
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}

	public user login(String email, String password) {
		

		try {
			DBconnection dbc = new DBconnection();
			con = dbc.getConnection();

			PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE   email=? AND password=?");
			
			ps.setString(1, email);
			ps.setString(2, password);
			

			ResultSet rs = ps.executeQuery();
			if (rs.next()) {

				u.setId(rs.getInt("id"));
				u.setName(rs.getString("name"));
				u.setEmail(rs.getString("email"));
				u.setRole(rs.getString("role"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return u;
	}

	@Override
	public List<user> getAllUsers() {
		List<user> list=new ArrayList<>();
		try {
			DBconnection dbc = new DBconnection();
			con = dbc.getConnection();

			PreparedStatement ps = con.prepareStatement("select * from users");
			ResultSet rs=ps.executeQuery();
			while (rs.next()) {
	            user u = new user();
	            u.setId(rs.getInt("id"));
	            u.setName(rs.getString("name"));
	            u.setEmail(rs.getString("email"));
	            u.setRole(rs.getString("role"));
	            list.add(u);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return list;
	}
}
