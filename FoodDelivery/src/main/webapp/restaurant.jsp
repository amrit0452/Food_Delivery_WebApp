<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.tap.model.Restaurant" %>

    <!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>FoodExpress | Restaurants</title>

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

/* ================= NAVBAR ================= */
.navbar{
    position:sticky;
    top:0;
    z-index:100;
    background:rgba(255,255,255,0.95);
    backdrop-filter:blur(10px);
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
    position:relative;
}

.nav-links a::after{
    content:'';
    position:absolute;
    width:0%;
    height:2px;
    background:#ff5200;
    left:0;
    bottom:-6px;
    transition:.3s;
}

.nav-links a:hover::after{
    width:100%;
}

/* ================= HEADER ================= */
.header{
    padding:50px 70px 20px;
}

.header h1{
    font-size:36px;
}

.header p{
    margin-top:8px;
    color:#666;
}

/* ================= GRID ================= */
.restaurant-grid{
    padding:30px 70px 70px;
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(270px,1fr));
    gap:35px;
}

/* ================= CARD ================= */
.card{
    background:#fff;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 15px 35px rgba(0,0,0,0.08);
    transition:.35s;
    cursor:pointer;
}

.card:hover{
    transform:translateY(-12px) scale(1.02);
    box-shadow:0 30px 60px rgba(0,0,0,0.15);
}

.card img{
    width:100%;
    height:190px;
    object-fit:cover;
}

.card-body{
    padding:16px;
}

.card-title{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.card-title h3{
    font-size:18px;
    font-weight:700;
}
.card-link{
    text-decoration:none;
    color:inherit;
    display:block;
}


.rating{
    background:linear-gradient(135deg,#48c479,#2bb673);
    color:#fff;
    padding:5px 9px;
    border-radius:8px;
    font-size:14px;
    font-weight:600;
}

.eta{
    margin:10px 0;
    font-weight:600;
}

.desc{
    font-size:14px;
    color:#666;
    margin-bottom:6px;
}

.location{
    font-size:14px;
    color:#777;
}

/* ================= RESPONSIVE ================= */
@media(max-width:768px){
    .navbar,.header,.restaurant-grid{
        padding-left:20px;
        padding-right:20px;
    }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="logo">FoodExpress</div>
    <ul class="nav-links">
        <li><a href="#">Home</a></li>
        <li><a href="cart.html">Cart</a></li>
        <li><a href="registration.jsp">Login</a></li>
        <li><a href="#">Profile</a></li>
    </ul>
</nav>

<!-- HEADER -->
<section class="header">
    <h1>Restaurants Near You</h1>
    <p>Discover the best food delivered at your doorstep</p>
</section>

<!-- RESTAURANTS -->
<section class="restaurant-grid">

<!-- CARD TEMPLATE (20 cards) -->



<% 

	List<Restaurant> allRestaurant = (List<Restaurant>)request.getAttribute("allRestaurant");

	for(Restaurant restaurant: allRestaurant) {
	%>
	<a href="menu?restaurantID=<%= restaurant.getRestaurantId() %>" class="card-link">
	<div class="card">
	<img src="<%= restaurant.getImageURL() %>">
	<div class="card-body">
	<div class="card-title"><h3><%= restaurant.getName() %></h3><span class="rating"><%= restaurant.getRating() %> ⭐</span></div>
	<div class="eta"><%= restaurant.getDeliverytime() %></div>
	<div class="desc"><%= restaurant.getCuisinetype() %></div>
	<div class="location"><%= restaurant.getAddress() %></div>
	</div></div>
	</a>
	<%
}
%>



</section>

</body>
</html>
    