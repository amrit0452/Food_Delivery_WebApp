package com.tap.servlets;

import java.io.IOException;
import java.io.PrintWriter;

import com.tap.daoimpl.UserRegistrationDAOImpl;
import com.tap.model.UserRegistration;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



public class RegistrationServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String username = req.getParameter("username");
		
		PrintWriter out = resp.getWriter();
		out.println(username);
		
		String email = req.getParameter("email");
		String phone = req.getParameter("phone");
		String password = req.getParameter("password");
		
		UserRegistration newuser = new UserRegistration(username,email,phone, password);
		
		UserRegistrationDAOImpl userimpl = new UserRegistrationDAOImpl();
		int res = userimpl.addUser(newuser);
		System.out.println(res + "user added");
	}
}
