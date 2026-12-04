package servlet;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;
import java.nio.file.*;

@WebServlet("/UploadServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 15    // 15MB
)
public class UploadServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "uploaded_songs";  // This folder must exist in webapp/

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("name") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Part filePart = request.getPart("songFile");
        if (filePart == null || filePart.getSize() == 0) {
            request.setAttribute("message", "❌ No file selected.");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }

        String originalFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String timeStamp = String.valueOf(System.currentTimeMillis());
        String newFileName = timeStamp + "_" + originalFileName;

        // Save under webapp/uploaded_songs
        String uploadPath = getServletContext().getRealPath("/") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();

        File targetFile = new File(uploadDir, newFileName);

        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, targetFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
            request.setAttribute("message", "✅ File uploaded successfully: " + newFileName);
        } catch (IOException e) {
            e.printStackTrace();
            request.setAttribute("message", "❌ Upload failed: " + e.getMessage());
        }

        request.getRequestDispatcher("upload.jsp").forward(request, response);
    }
}
