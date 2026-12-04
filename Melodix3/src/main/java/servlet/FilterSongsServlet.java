package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;

@WebServlet("/FilterSongsServlet")
public class FilterSongsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String genre = request.getParameter("genre");
        List<Map<String, String>> songs = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/melodixdb", "root", "yourpassword");

            String sql = "SELECT * FROM songs WHERE genre = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, genre);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> song = new HashMap<>();
                song.put("title", rs.getString("title"));
                song.put("artist", rs.getString("artist"));
                song.put("genre", rs.getString("genre"));
                song.put("filepath", rs.getString("filepath"));
                songs.add(song);
            }

            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("songs", songs);
        RequestDispatcher rd = request.getRequestDispatcher("searchmusic.jsp");
        rd.forward(request, response);
    }
}
