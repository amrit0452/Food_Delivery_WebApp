<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, com.tap.model.Cart, com.tap.model.CartItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>FoodExpress | Cart</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:linear-gradient(135deg,#fff3e6,#ffffff);
}

/* NAVBAR */
.navbar{
    position:sticky;
    top:0;
    background:#fff;
    padding:16px 70px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

.logo{
    font-size:26px;
    font-weight:800;
    color:#ff5200;
}

.nav-links{
    list-style:none;
    display:flex;
    gap:35px;
}

.nav-links a{
    text-decoration:none;
    color:#333;
    font-weight:600;
}

/* HEADER */
.header{
    padding:40px 70px 20px;
}

.header h1{
    font-size:34px;
}

.header p{
    color:#666;
    margin-top:6px;
}

/* LAYOUT */
.cart-container{
    padding:20px 70px 70px;
    display:grid;
    grid-template-columns:2fr 1fr;
    gap:30px;
}

/* CART ITEMS */
.cart-items{
    background:#fff;
    border-radius:20px;
    padding:20px;
    box-shadow:0 15px 35px rgba(0,0,0,0.08);
}

.cart-item{
    display:flex;
    gap:16px;
    padding:16px 0;
    border-bottom:1px solid #eee;
}

.cart-item:last-child{
    border-bottom:none;
}

.cart-item img{
    width:100px;
    height:90px;
    border-radius:12px;
    object-fit:cover;
}

.item-details{
    flex:1;
}

.item-details h3{
    font-size:17px;
    font-weight:700;
}

.item-bottom{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-top:8px;
}

.price{
    font-weight:800;
    font-size:16px;
}

/* QUANTITY CONTROL */
.qty-box{
    display:flex;
    align-items:center;
    gap:8px;
}

.qty-btn{
    width:28px;
    height:28px;
    border-radius:50%;
    border:1px solid #ccc;
    background:#fff;
    font-weight:700;
    cursor:pointer;
}

.qty-count{
    font-weight:700;
}

/* REMOVE */
.remove-btn{
    margin-left:12px;
    background:#fff;
    border:1px solid #ff5200;
    color:#ff5200;
    padding:5px 12px;
    border-radius:8px;
    font-weight:600;
    cursor:pointer;
}

.remove-btn:hover{
    background:#ff5200;
    color:#fff;
}

/* SUMMARY */
.summary{
    background:#fff;
    border-radius:20px;
    padding:22px;
    box-shadow:0 15px 35px rgba(0,0,0,0.08);
}

.summary-row{
    display:flex;
    justify-content:space-between;
    margin-bottom:10px;
}

.summary-row.total{
    font-weight:800;
    font-size:18px;
    border-top:1px solid #eee;
    padding-top:12px;
}

.checkout-btn{
    width:100%;
    margin-top:18px;
    padding:12px;
    border:none;
    border-radius:12px;
    background:linear-gradient(135deg,#ff5200,#ff7b33);
    color:#fff;
    font-size:16px;
    font-weight:800;
    cursor:pointer;
}
/*--------------- EMPTY CART -----------*/


.empty-cart{
    text-align:center;
    padding:40px 20px;
}

.empty-cart p{
    font-size:18px;
    color:#666;
    margin-bottom:20px;
}

.add-items-btn{
    padding:12px 26px;
    border-radius:12px;
    border:none;
    background:linear-gradient(135deg,#ff5200,#ff7b33);
    color:#fff;
    font-size:16px;
    font-weight:700;
    cursor:pointer;
}


/* RESPONSIVE */
@media(max-width:900px){
    .cart-container{
        grid-template-columns:1fr;
    }
}
</style>
</head>

<body>

<nav class="navbar">
    <div class="logo">FoodExpress</div>
    <ul class="nav-links">
        <li><a href="#">Home</a></li>
        <li><a href="#">Menu</a></li>
        <li><a href="#">Profile</a></li>
    </ul>
</nav>

<section class="header">
    <h1>Your Cart</h1>
    <p>Review items before placing your order</p>
</section>

<section class="cart-container">

<div class="cart-items">

<%
	Cart cart = (Cart) session.getAttribute("cart");
	Integer restaurantID = (Integer) session.getAttribute("restaurantID");
	
	if( cart != null && !cart.getItems().isEmpty()){
		for(CartItem item: cart.getItems().values()){
			%>
			<div class="cart-item">
		    <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092">
		    <div class="item-details">
		        <h3><%= item.getName() %></h3>
		        <div class="item-bottom">
		            <span class="price">₹ <%= item.getPrice() %></span>
			            
		            <div class="qty-box">
		                <input type="submit" value="-" class="qty-btn">
		                <span class="qty-count"><%= item.getQuantity() %></span>
		                <input type="submit" value="+" class="qty-btn">
		                <input type="submit" value="Remove" class="remove-btn">
		            </div>
		        </div>
		    </div>
		</div>
<% 
	}
	} else {
%>


    <!-- EMPTY CART UI -->
    <div class="empty-cart">
        <p>Your cart is empty</p>

        <form action="restaurant" method="get">
            <input type="submit" value="Add Items" class="add-items-btn">
        </form>
    </div>

<%
    }
%>
<!-- ITEM 1 -->


<!-- ITEM 2 
<div class="cart-item">
    <img src="https://images.unsplash.com/photo-1589301760014-d929f3979dbc">
    <div class="item-details">
        <h3>Chicken Biryani</h3>
        <div class="item-bottom">
            <span class="price">₹260</span>
            <div class="qty-box">
                <input type="submit" value="-" class="qty-btn">
                <span class="qty-count">1</span>
                <input type="submit" value="+" class="qty-btn">
                <input type="submit" value="Remove" class="remove-btn">
            </div>
        </div>
    </div>
</div>
-->
<!-- ITEM 3 -->


<div class="summary">
    <div class="summary-row"><span>Item Total</span><span>₹880</span></div>
    <div class="summary-row"><span>Delivery Fee</span><span>₹40</span></div>
    <div class="summary-row"><span>Taxes</span><span>₹50</span></div>
    <div class="summary-row total"><span>Grand Total</span><span>₹970</span></div>
    <input type="submit" value="Proceed to Checkout" class="checkout-btn">
</div>

</section>

</body>
</html>
