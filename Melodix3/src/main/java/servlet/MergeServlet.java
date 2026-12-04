package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;

@WebServlet("/MergeServlet")
@MultipartConfig
public class MergeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Part part1 = request.getPart("song1");
        Part part2 = request.getPart("song2");

        InputStream in1 = part1.getInputStream();
        InputStream in2 = part2.getInputStream();

        ByteArrayOutputStream merged = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int length;

        while ((length = in1.read(buffer)) > 0) {
            merged.write(buffer, 0, length);
        }
        while ((length = in2.read(buffer)) > 0) {
            merged.write(buffer, 0, length);
        }

        response.setContentType("audio/mpeg");
        response.setHeader("Content-Disposition", "attachment;filename=merged.mp3");
        response.getOutputStream().write(merged.toByteArray());
    }
}
