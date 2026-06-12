package com.ipl;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addPlayer")
public class AddPlayerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String playerName = request.getParameter("playerName");
        int teamId = Integer.parseInt(request.getParameter("teamId"));
        String role = request.getParameter("role");

        try {

            Connection conn = DBConnection.getConnection();

            String sql =
                    "INSERT INTO players(player_name, team_id, role) VALUES(?,?,?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, playerName);
            ps.setInt(2, teamId);
            ps.setString(3, role);

            ps.executeUpdate();

            ps.close();
            conn.close();

            response.sendRedirect("players");

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}