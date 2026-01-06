package com.tap.servlets;

import java.io.IOException;

import com.tap.daoimpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/cart")
public class CartServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		System.out.println("cart servlet called");
		
		
		// session se data lene ke liye
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		Integer oldRestaurantId = (Integer)session.getAttribute("oldRestaurantId");
		
		// ye menu.jsp se aa rha hai 
		int restaurantID = Integer.parseInt(req.getParameter("restaurantID"));
		
		if(cart == null || oldRestaurantId != restaurantID) {
			cart = new Cart();
			
			// yha par cart servlet me add kar rhe hai 
			session.setAttribute("cart", cart);
			session.setAttribute("oldRestaurantId", restaurantID);
		}
		
		String action = req.getParameter("action");
		
		if(action.equals("add")) {
			// cart me add krne ke liye itemid and quantity chahiye na form menu.jsp jo ki req object me present hai esliye parameter req and cart hai 
			addItemToCart(req,cart);
			
		} else if (action.equals("update")) {
			
			updateItemOfCart(req,cart);
			
		} else if(action.equals("delete")) {
			
			deleteItemFromCart(req,cart);
		}
	}

	private void addItemToCart(HttpServletRequest req, Cart cart) {
		// CartItem.java dekh lena charo variable esliye liye hai 
		int itemid = Integer.parseInt(req.getParameter("itemid"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		System.out.println("item id received from req." + itemid);
		System.out.println("quantity received from req." + quantity);
		
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();
		Menu1 menu = menuDAOImpl.getMenuById(itemid); 
		
		String itemname = menu.getName();
		double price = Double.parseDouble(menu.getPrice());
		
		CartItem cartItem = new CartItem(itemid, itemname, quantity, price);
		
		cart.addItem(cartItem);
		
		
		
	}
	private void deleteItemFromCart(HttpServletRequest req, Cart cart) {
		// TODO Auto-generated method stub
		
	}

	private void updateItemOfCart(HttpServletRequest req, Cart cart) {
		// TODO Auto-generated method stub
		
	}

}
