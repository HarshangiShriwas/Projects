<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Merge Songs - Melodix</title>
    <style>
        body { font-family: Arial; text-align: center; padding: 40px; }
        form { background: #f9f9f9; padding: 20px; border-radius: 12px; display: inline-block; }
    </style>
</head>
<body>
    <h2>🔗 Merge Two MP3 Songs</h2>
    <form action="MergeServlet" method="post" enctype="multipart/form-data">
        <label>Select First Song:</label><br>
        <input type="file" name="song1" accept=".mp3" required><br><br>
        <label>Select Second Song:</label><br>
        <input type="file" name="song2" accept=".mp3" required><br><br>
        <input type="submit" value="Merge Songs">
    </form>
</body>
</html>
