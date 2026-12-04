package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;

@WebServlet("/DownloadServlet")
public class DownloadServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploaded_songs";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fileName = request.getParameter("file");

        if (fileName == null || fileName.trim().isEmpty()) {
            response.setContentType("text/html");
            response.getWriter().println("❌ File name is missing.");
            return;
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File file = new File(uploadPath, fileName).getCanonicalFile();

        if (!file.getPath().startsWith(new File(uploadPath).getCanonicalPath())) {
            response.setContentType("text/html");
            response.getWriter().println("❌ Access denied.");
            return;
        }

        if (!file.exists()) {
            response.setContentType("text/html");
            response.getWriter().println("❌ File not found: " + fileName);
            return;
        }

        // Determine content type
        String mimeType = getServletContext().getMimeType(file.getAbsolutePath());
        if (mimeType == null) {
            mimeType = "application/octet-stream";
        }

        // Set headers for download
        response.setContentType(mimeType);
        response.setHeader("Content-Disposition", "attachment;filename=\"" + fileName + "\"");
        response.setHeader("Content-Length", String.valueOf(file.length()));
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setHeader("Expires", "0");

        // Read and write the file content
        try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(file));
             BufferedOutputStream out = new BufferedOutputStream(response.getOutputStream())) {

            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = in.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }
    }
}
