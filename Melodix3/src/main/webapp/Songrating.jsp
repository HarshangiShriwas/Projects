<%@ page import="java.sql.*" %>
<%
    String songId = request.getParameter("songId");
    String userId = (String) session.getAttribute("userId");
%>

<html>
<head>
    <title>Song Rating</title>
    <style>
        /* add CSS styles here */
    </style>
</head>
<body>
    <h2>Song Rating</h2>
    <form action="rateSong" method="post">
        <input type="hidden" name="songId" value="<%= songId %>">
        <input type="hidden" name="userId" value="<%= userId %>">
        <label for="rating">Rating:</label>
        <select name="rating" id="rating">
            <option value="1">1</option>
            <option value="2">2</option>
            <option value="3">3</option>
            <option value="4">4</option>
            <option value="5">5</option>
        </select>
        <br><br>
        <label for="feedback">Feedback:</label>
        <textarea name="feedback" id="feedback"></textarea>
        <br><br>
        <input type="submit" value="Submit Rating">
    </form>
</body>
</html>

Rate Song Servlet

Create a RateSongServlet that handles the rating submission:

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RateSongServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String songId = request.getParameter("songId");
        String userId = request.getParameter("userId");
        int rating = Integer.parseInt(request.getParameter("rating"));
        String feedback = request.getParameter("feedback");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/musicdb", "root", "password");
            PreparedStatement ps = con.prepareStatement("INSERT INTO song_ratings (song_id, user_id, rating, feedback) VALUES (?, ?, ?, ?)");
            ps.setString(1, songId);
            ps.setString(2, userId);
            ps.setInt(3, rating);
            ps.setString(4, feedback);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("song_details.jsp?songId=" + songId);
        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }
}