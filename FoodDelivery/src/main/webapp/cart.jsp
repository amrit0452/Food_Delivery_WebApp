<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
 <%@ page import="java.util.List, com.tap.model.Cart, com.tap.model.CartItem" %>    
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

/* ========== PAGE HEADER ========== */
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

/* ========== CART LAYOUT ========== */
.cart-container{
    padding:20px 70px 70px;
    display:grid;
    grid-template-columns:2fr 1fr;
    gap:30px;
}

/* ========== CART ITEMS ========== */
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
    object-fit:cover;
    border-radius:12px;
}

.item-details{
    flex:1;
}

.item-details h3{
    font-size:17px;
    font-weight:700;
}

.item-details p{
    font-size:14px;
    color:#666;
    margin:4px 0;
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

.qty{
    display:flex;
    align-items:center;
    gap:10px;
}

.qty span{
    font-weight:700;
}

.qty button{
    width:28px;
    height:28px;
    border-radius:50%;
    border:1px solid #ccc;
    background:#fff;
    cursor:pointer;
    font-weight:700;
}

/* ========== BILL SUMMARY ========== */
.summary{
    background:#fff;
    border-radius:20px;
    padding:22px;
    height:fit-content;
    box-shadow:0 15px 35px rgba(0,0,0,0.08);
}

.summary h3{
    margin-bottom:15px;
}

.summary-row{
    display:flex;
    justify-content:space-between;
    margin-bottom:10px;
    font-size:15px;
}

.summary-row.total{
    font-size:18px;
    font-weight:800;
    border-top:1px solid #eee;
    padding-top:12px;
    margin-top:12px;
}

.checkout-btn{
    margin-top:18px;
    width:100%;
    padding:12px;
    border:none;
    border-radius:12px;
    background:linear-gradient(135deg,#ff5200,#ff7b33);
    color:#fff;
    font-size:16px;
    font-weight:800;
    cursor:pointer;
}

.checkout-btn:hover{
    opacity:.9;
}

/* ========== RESPONSIVE ========== */
@media(max-width:900px){
    .cart-container{
        grid-template-columns:1fr;
    }
}

@media(max-width:768px){
    .navbar,.header,.cart-container{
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
        <li><a href="restaurants.html">Home</a></li>
        <li><a href="menu.html">Menu</a></li>
        <li><a href="#">Profile</a></li>
    </ul>
</nav>

<!-- HEADER -->
<section class="header">
    <h1>Your Cart</h1>
    <p>Review items before placing your order</p>
</section>

<!-- CART -->
<section class="cart-container">

<!-- CART ITEMS -->
<div class="cart-items">
<% 
	Cart cart = (Cart) session.getAttribute("cart");
	 Integer restaurantID =(Integer)session.getAttribute("restaurantID");
	 if(cart != null && !cart.getItems().isEmpty()){
		 for(CartItem item : cart.getItems().values()){
%>
    <div class="cart-item">
        <img src="https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=800&q=80">
        <div class="item-details">
            <h3><%= item.getName() %></h3>
            <p>Rich & creamy paneer curry</p>
            <div class="item-bottom">
                <span class="price">₹<%= item.getPrice() %></span>
                <div class="qty">
                    <button>-</button>
                    <span>1</span>
                    <button>+</button>
                </div>
            </div>
        </div>
    </div>
	<%
		 }
	 }
	%>		 

    <!-- Item 1 -->

    <!-- Item 2 -->
    <div class="cart-item">
        <img src="https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=800&q=80">
        <div class="item-details">
            <h3>Chicken Biryani</h3>
            <p>Aromatic & spicy biryani</p>
            <div class="item-bottom">
                <span class="price">₹260</span>
                <div class="qty">
                    <button>-</button>
                    <span>2</span>
                    <button>+</button>
                </div>
            </div>
        </div>
    </div>


</div>

<!-- SUMMARY -->
<div class="summary">
    <h3>Bill Summary</h3>

    <div class="summary-row">
        <span>Item Total</span>
        <span>₹920</span>
    </div>

    <div class="summary-row">
        <span>Delivery Fee</span>
        <span>₹40</span>
    </div>

    <div class="summary-row">
        <span>Taxes</span>
        <span>₹50</span>
    </div>

    <div class="summary-row total">
        <span>Grand Total</span>
        <span>₹1010</span>
    </div>

    <button class="checkout-btn">Proceed to Checkout</button>
</div>

</section>

</body>
</html>
    