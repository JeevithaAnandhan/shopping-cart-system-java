package com.shoppingcart.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.shoppingcart.db.DBConnection;

@WebServlet("/removeCart")
public class RemoveFromCartServlet extends HttpServlet {
private static final long serialVersionUID = 1L;

@Override
protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
        throws ServletException, IOException {
    try {

        int cartId = Integer.parseInt(
                request.getParameter("cartId"));

        Connection con =
                DBConnection.getConnection();

        PreparedStatement ps =
                con.prepareStatement(
                "DELETE FROM cart WHERE cart_id=?");

        ps.setInt(1, cartId);

        ps.executeUpdate();

        response.sendRedirect("cart.jsp");

    } catch (Exception e) {
        e.printStackTrace();
    }
}


}
