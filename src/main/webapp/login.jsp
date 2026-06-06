<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    background:#050816;
    overflow:hidden;
    display:flex;
    justify-content:center;
    align-items:center;
    color:white;
}

.bg-glow{
    position:absolute;
    border-radius:50%;
    filter:blur(120px);
}

.glow1{
    width:400px;
    height:400px;
    background:#6c63ff;
    top:-100px;
    left:-100px;
    opacity:.35;
}

.glow2{
    width:350px;
    height:350px;
    background:#00d4aa;
    bottom:-100px;
    right:-100px;
    opacity:.25;
}

.login-wrapper{
    width:1100px;
    height:650px;
    display:flex;
    border-radius:30px;
    overflow:hidden;
    backdrop-filter:blur(20px);
    border:1px solid rgba(255,255,255,.08);
    background:rgba(255,255,255,.03);
    box-shadow:0 25px 60px rgba(0,0,0,.5);
    position:relative;
    z-index:5;
}

.brand-side{
    flex:1;
    padding:60px;
    background:linear-gradient(
    135deg,
    rgba(108,99,255,.25),
    rgba(0,212,170,.12)
    );
    display:flex;
    flex-direction:column;
    justify-content:center;
}

.brand-logo{
    font-size:42px;
    font-weight:bold;
    margin-bottom:30px;
}

.brand-side h1{
    font-size:60px;
    margin-bottom:20px;
}

.brand-side p{
    font-size:18px;
    color:#cbd5e1;
    line-height:1.8;
    max-width:500px;
}

.features{
    margin-top:40px;
}

.feature{
    margin-bottom:18px;
    font-size:17px;
}

.login-card{
    width:430px;
    padding:60px;
    background:rgba(255,255,255,.04);
    display:flex;
    flex-direction:column;
    justify-content:center;
}

.login-card h2{
    font-size:42px;
    margin-bottom:10px;
}

.subtitle{
    color:#94a3b8;
    margin-bottom:35px;
}

.input-group{
    margin-bottom:20px;
}

.input-group label{
    display:block;
    margin-bottom:8px;
    color:#d1d5db;
}

.input-group input{
    width:100%;
    padding:16px;
    border:none;
    outline:none;
    border-radius:12px;
    background:#111827;
    color:white;
    border:1px solid rgba(255,255,255,.08);
}

.input-group input:focus{
    border-color:#6c63ff;
}

.login-btn{
    width:100%;
    padding:16px;
    border:none;
    border-radius:12px;
    cursor:pointer;
    margin-top:10px;
    font-size:16px;
    font-weight:bold;
    color:white;
    background:linear-gradient(
    135deg,
    #6c63ff,
    #00d4aa
    );
    transition:.3s;
}

.login-btn:hover{
    transform:translateY(-3px);
}

.register-link{
    margin-top:25px;
    text-align:center;
    color:#94a3b8;
}

.register-link a{
    color:#00d4aa;
    text-decoration:none;
    font-weight:bold;
}

@media(max-width:900px){

    .brand-side{
        display:none;
    }

    .login-wrapper{
        width:95%;
    }

    .login-card{
        width:100%;
    }
}

</style>

</head>

<body>

<div class="bg-glow glow1"></div>
<div class="bg-glow glow2"></div>

<div class="login-wrapper">

    <div class="brand-side">

        <div class="brand-logo">
            ⚡ NexaStore
        </div>

        <h1>
            Welcome Back
        </h1>

        <p>
            Premium shopping experience powered by
            JSP, Servlets & MySQL.
        </p>

        <div class="features">

            <div class="feature">
                🚀 Fast Shopping Experience
            </div>

            <div class="feature">
                🛒 Smart Cart Management
            </div>

            <div class="feature">
                🔒 Secure Login System
            </div>

            <div class="feature">
                💎 Modern Premium Interface
            </div>

        </div>

    </div>

    <div class="login-card">

        <h2>Login</h2>

        <p class="subtitle">
            Access your NexaStore account
        </p>

        <form action="login" method="post">

            <div class="input-group">

                <label>Email Address</label>

                <input
                    type="email"
                    name="email"
                    placeholder="Enter Email"
                    required>

            </div>

            <div class="input-group">

                <label>Password</label>

                <input
                    type="password"
                    name="password"
                    placeholder="Enter Password"
                    required>

            </div>

            <button type="submit" class="login-btn">
                Login to NexaStore
            </button>

        </form>

        <div class="register-link">
            New User?
            <a href="register.jsp">
                Create Account
            </a>
        </div>

    </div>

</div>
</body>
</html>