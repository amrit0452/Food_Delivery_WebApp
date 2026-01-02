<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>FoodExpress | Register</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:linear-gradient(135deg,#fff3e6,#ffffff);
    display:flex;
    flex-direction:column;
}

/* ========== NAVBAR ========== */
.navbar{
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

/* ========== FORM CONTAINER ========== */
.register-wrapper{
    flex:1;
    display:flex;
    justify-content:center;
    align-items:center;
    padding:40px 20px;
}

.register-card{
    width:100%;
    max-width:420px;
    background:#fff;
    border-radius:20px;
    padding:35px;
    box-shadow:0 25px 60px rgba(0,0,0,0.12);
}

/* ========== TITLE ========== */
.register-card h2{
    text-align:center;
    margin-bottom:8px;
}

.register-card p{
    text-align:center;
    color:#666;
    margin-bottom:25px;
}

/* ========== INPUT GROUP ========== */
.input-group{
    margin-bottom:18px;
}

.input-group label{
    font-size:14px;
    font-weight:600;
    display:block;
    margin-bottom:6px;
}

.input-group input{
    width:100%;
    padding:12px 14px;
    border-radius:10px;
    border:1px solid #ddd;
    font-size:15px;
    outline:none;
}

.input-group input:focus{
    border-color:#ff5200;
}

/* ========== BUTTON ========== */
.btn{
    width:100%;
    padding:13px;
    border:none;
    border-radius:12px;
    background:linear-gradient(135deg,#ff5200,#ff7b33);
    color:#fff;
    font-size:16px;
    font-weight:700;
    cursor:pointer;
    margin-top:10px;
}

.btn:hover{
    opacity:0.9;
}

/* ========== FOOTER TEXT ========== */
.footer-text{
    text-align:center;
    margin-top:20px;
    font-size:14px;
}

.footer-text a{
    color:#ff5200;
    font-weight:600;
    text-decoration:none;
}

/* ========== RESPONSIVE ========== */
@media(max-width:768px){
    .navbar{
        padding:16px 20px;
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
        <li><a href="#">Login</a></li>
    </ul>
</nav>

<!-- REGISTER FORM -->
<div class="register-wrapper">
    <div class="register-card">
        <h2>Create Account</h2>
        <p>Sign up to explore delicious food near you</p>

        <form action="callingRegistrationServlet">
            <div class="input-group">
                <label>Full Name</label>
                <input type="text" name = "username" placeholder="Enter your full name">
            </div>

            <div class="input-group">
                <label>Email Address</label>
                <input type="email" name="email" placeholder="Enter your email">
            </div>

            <div class="input-group">
                <label>Mobile Number</label>
                <input type="tel" name="phone" placeholder="Enter mobile number">
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" placeholder="Create password">
            </div>

            <div class="input-group">
                <label>Confirm Password</label>
                <input type="password"  placeholder="Confirm password">
            </div>

            <button  type="submit" class="btn">Register</button>
        </form>

        <div class="footer-text">
            Already have an account?
            <a href="#">Login</a>
        </div>
    </div>
</div>

</body>
</html>
