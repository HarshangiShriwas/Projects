package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/MoodServlet")
public class MoodServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String mood = request.getParameter("mood");
        List<Map<String, String>> songs = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/melodixdb", "root", "root");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM songs WHERE genre = ?");
            ps.setString(1, mood);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, String> song = new HashMap<>();
                song.put("title", rs.getString("title"));
                song.put("filepath", rs.getString("filepath"));
                songs.add(song);
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("songs", songs);
        request.setAttribute("mood", mood);
        RequestDispatcher rd = request.getRequestDispatcher("mood_songs.jsp");
        rd.forward(request, response);
    }
}
