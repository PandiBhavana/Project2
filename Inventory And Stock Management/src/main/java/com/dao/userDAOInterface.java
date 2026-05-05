package com.dao;

import java.util.List;

import com.model.user;

public interface userDAOInterface {
	public String registerUser(user u);
	public user login(String email, String password);
	public List<user> getAllUsers();
}
