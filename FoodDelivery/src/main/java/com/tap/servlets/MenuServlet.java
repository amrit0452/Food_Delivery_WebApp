package com.tap.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Menu1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
	
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int restaurantID = Integer.parseInt(req.getParameter("restaurantID"));
		
		System.out.println("menu servlet called ");
		
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		List<Menu1> allMenuByRestaurant = menuDAOImpl.getAllMenu(restaurantID);
		
		for(Menu1 menu: allMenuByRestaurant) {
			System.out.println(menu);
		}
		
		req.setAttribute("allMenuByRestaurant", allMenuByRestaurant);
		
		RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);
		
		
	}
}
