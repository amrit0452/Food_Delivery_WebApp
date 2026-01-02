<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ page import="java.util.List, com.tap.model.Menu" %>
 
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>FoodExpress | Menu</title>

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

/* ========== NAVBAR ========== */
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
}

/* ========== HEADER ========== */
.header{
    padding:40px 70px 20px;
}

.header h1{
    font-size:34px;
}

.header p{
    margin-top:6px;
    color:#666;
}

/* ========== MENU LIST ========== */
.menu-list{
    padding:20px 70px 70px;
    display:flex;
    flex-direction:column;
    gap:25px;
}

/* ========== HORIZONTAL CARD ========== */
.menu-item{
    background:#fff;
    border-radius:18px;
    display:flex;
    gap:20px;
    padding:16px;
    box-shadow:0 12px 30px rgba(0,0,0,0.08);
    transition:.3s;
}

.menu-item:hover{
    transform:translateY(-6px);
    box-shadow:0 25px 45px rgba(0,0,0,0.14);
}

.menu-item img{
    width:160px;
    height:130px;
    object-fit:cover;
    border-radius:14px;
}

/* ========== CONTENT ========== */
.menu-content{
    flex:1;
    display:flex;
    flex-direction:column;
    justify-content:space-between;
}

.menu-top{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.menu-top h3{
    font-size:20px;
    font-weight:700;
}

.rating{
    background:linear-gradient(135deg,#48c479,#2bb673);
    color:#fff;
    padding:4px 10px;
    border-radius:8px;
    font-size:14px;
    font-weight:600;
}

.desc{
    margin:8px 0;
    font-size:14px;
    color:#666;
    max-width:550px;
}

/* ========== FOOTER ========== */
.menu-bottom{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.price{
    font-size:20px;
    font-weight:800;
}

.add-btn{
    padding:8px 18px;
    border:none;
    border-radius:10px;
    background:linear-gradient(135deg,#ff5200,#ff7b33);
    color:#fff;
    font-weight:700;
    cursor:pointer;
}

.add-btn:hover{
    opacity:0.9;
}

/* ========== RESPONSIVE ========== */
@media(max-width:768px){
    .navbar,.header,.menu-list{
        padding-left:20px;
        padding-right:20px;
    }

    .menu-item{
        flex-direction:column;
    }

    .menu-item img{
        width:100%;
        height:200px;
    }
}
</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="logo">FoodExpress</div>
    <ul class="nav-links">
        <li><a href="restaurants.html">Home</a></li>
        <li><a href="#">Cart</a></li>
        <li><a href="#">Profile</a></li>
    </ul>
</nav>

<!-- HEADER -->
<section class="header">
    <h1>Restaurant Menu</h1>
    <p>Handcrafted dishes made with love</p>
</section>

<!-- MENU LIST -->
<section class="menu-list">
<%
	List<Menu> allMenuByRestaurant = (List<Menu>)request.getAttribute("allMenuByRestaurant");

	for(Menu menu: allMenuByRestaurant) {
		%>
		<div class="menu-item">
		<img src="<%= menu.getImageURL() %>">
		<div class="menu-content">
		    <div>
		        <div class="menu-top">
		            <h3><%= menu.getName() %></h3>
		            <span class="rating"><%= menu.getRating() %>⭐</span>
		        </div>
		        <p class="desc"><%= menu.getDescription() %></p>
		    </div>
		    <div class="menu-bottom">
		        <span class="price">₹ <%= menu.getPrice() %></span>
		        
		        <form action="cart" >
		        	<input type="hidden" name="itemid" value="<%= menu.getMenuid() %>"> 
		        	<input type="hidden" name="restaurantID" value="<%= menu.getRestaurantid()%>"> 
		        	<input type="hidden" name="quantity" value="1"> 
		        	<input type="hidden" name="action" value="add"> 
		        <button type="submit"  class="add-btn">Add to Cart</button>
		        </form>
		    </div>
		</div>
		</div>
<%
	}

%>
<!-- 1 -->







<!-- Add more items same way (total 10) -->

</section>

</body>
</html>
    	