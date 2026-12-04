<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Trim Song - Melodix</title>
    <style>
        body { font-family: Arial; text-align: center; padding: 40px; }
        form { background: #f9f9f9; padding: 20px; border-radius: 12px; display: inline-block; }
    </style>
</head>
<body>
    <h2>🎵 Trim MP3 Song</h2>
    <form action="TrimServlet" method="post" enctype="multipart/form-data">
        <input type="file" name="mp3file" accept=".mp3" required><br><br>
        Start Time (in sec): <input type="number" name="start" required><br><br>
        End Time (in sec): <input type="number" name="end" required><br><br>
        <input type="submit" value="Trim Song">
    </form>
</body>
</html>
