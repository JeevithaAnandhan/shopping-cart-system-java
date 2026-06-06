<%@ page import="java.sql.*" %>
<%@ page import="com.shoppingcart.db.DBConnection" %>
<%
String username =
        (String)session.getAttribute("userName");

if(username == null){

    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Cart</title>

<style>
body{
    background:#050816;
    color:white;
    font-family:'Segoe UI',sans-serif;
    margin:0;
}

.cart-container{
    width:90%;
    max-width:1200px;
    margin:40px auto;
}

.page-title{
    font-size:42px;
    margin-bottom:30px;
}

.cart-card{
    display:flex;
    gap:25px;
    background:rgba(255,255,255,.04);
    border:1px solid rgba(255,255,255,.08);
    border-radius:25px;
    padding:25px;
    margin-bottom:25px;
    backdrop-filter:blur(20px);
}

.cart-card img{
    width:180px;
    height:180px;
    object-fit:cover;
    border-radius:18px;
}

.product-details{
    flex:1;
}

.product-name{
    font-size:34px;
    font-weight:bold;
    margin-bottom:15px;
}

.price{
    color:#00d4aa;
    font-size:28px;
    margin-bottom:10px;
}

.qty{
    color:#cbd5e1;
    margin-bottom:10px;
}

.remove-btn{
    display:inline-block;
    margin-top:15px;
    background:#ef4444;
    color:white;
    text-decoration:none;
    padding:12px 20px;
    border-radius:12px;
}

.summary{
    background:rgba(255,255,255,.04);
    border:1px solid rgba(255,255,255,.08);
    border-radius:25px;
    padding:30px;
    margin-top:30px;
}

.summary h2{
    margin-bottom:20px;
}

.total{
    font-size:34px;
    color:#00d4aa;
    margin-bottom:25px;
}

.btn{
    display:inline-block;
    padding:14px 25px;
    text-decoration:none;
    border-radius:12px;
    margin-right:10px;
    color:white;
}

.shop-btn{
    background:#2563eb;
}

.checkout-btn{
    background:linear-gradient(
    135deg,
    #6c63ff,
    #00d4aa
    );
}
</style>

</head>
<body>

<h1>Cart Items</h1>

<%
double grandTotal = 0;

try{

    Connection con = DBConnection.getConnection();

    String sql =
        "SELECT c.cart_id, " +
        "p.product_name, " +
        "p.price, " +
        "p.image, " +
        "c.quantity " +
        "FROM cart c " +
        "JOIN products p " +
        "ON c.product_id = p.product_id";

    PreparedStatement ps = con.prepareStatement(sql);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        double total =
            rs.getDouble("price") *
            rs.getInt("quantity");

        grandTotal += total;
%>
<div class="cart-card">

    IMAGE

    <div class="product-details">

        PRODUCT NAME

        PRICE

        QUANTITY

        REMOVE BUTTON

    </div>

</div>
<div class="cart-item">

    <img src="<%=request.getContextPath()%>/images/<%= rs.getString("image") %>"
         width="150"
         height="150">

    <h2><%= rs.getString("product_name") %></h2>

    <p>
        Price :
        &#8377;<%= String.format("%,.0f", rs.getDouble("price")) %>
    </p>

    <p>
        Quantity :
        <%= rs.getInt("quantity") %>
    </p>

    <p>
        Total :
        &#8377;<%= String.format("%,.0f", total) %>
    </p>

    <a class="remove-btn"
       href="removeCart?cartId=<%= rs.getInt("cart_id") %>">
       Remove From Cart
    </a>

</div>

<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){

    out.println("<h2 style='color:red'>");
    out.println(e.getMessage());
    out.println("</h2>");

}
%>

<div class="summary">

    <h2>Order Summary</h2>

    <div class="total">
        &#8377;<%= String.format("%,.0f", grandTotal) %>
    </div>

    <a href="shop.jsp" class="btn shop-btn">
        Continue Shopping
    </a>

    <a href="#" class="btn checkout-btn">
        Checkout
    </a>

</div>

</body>
</html>