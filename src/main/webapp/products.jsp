<%@ page import="java.sql.*" %>
<%@ page import="com.shoppingcart.db.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products</title>

<style>

body{
    font-family: Arial, sans-serif;
    background:#f5f5f5;
}

h1{
    text-align:center;
}

table{
    width:80%;
    margin:auto;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
    text-align:center;
}

th{
    background:#007bff;
    color:white;
}

</style>

</head>
<body>

<h1>Available Products</h1>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Price</th>
    <th>Description</th>
    <th>Stock</th>
</tr>

<%
try{

    Connection con = DBConnection.getConnection();

    String sql = "SELECT * FROM products";

    PreparedStatement ps =
            con.prepareStatement(sql);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("product_id") %></td>
    <td><%= rs.getString("product_name") %></td>
    <td><%= rs.getDouble("price") %></td>
    <td><%= rs.getString("description") %></td>
    <td><%= rs.getInt("stock") %></td>
</tr>

<%
    }

}catch(Exception e){
    e.printStackTrace();
}
%>

</table>

</body>
</html>