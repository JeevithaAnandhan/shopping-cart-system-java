package com.shoppingcart.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.shoppingcart.db.DBConnection;

@WebServlet("/AddToCartServlet")
public class AddToCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession();

            String userName =
                    (String) session.getAttribute("userName");

            if(userName == null) {
                response.setStatus(401);
                return;
            }

            int productId =
                    Integer.parseInt(
                            request.getParameter("product_id"));

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO cart(user_id, product_id, quantity) VALUES (?, ?, ?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            // temporary user id
            Integer userId =
                    (Integer) session.getAttribute("userId");

            ps.setInt(1, userId);

            ps.setInt(2, productId);

            ps.setInt(3, 1);

            ps.executeUpdate();

            response.setStatus(200);

        } catch(Exception e) {

            e.printStackTrace();

            response.setStatus(500);
        }
    }
}