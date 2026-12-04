<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Modify Song - Melodix</title>
</head>
<body>
<h2>Modify Song</h2>
<form action="ModifyServlet" method="post">
    <label>Song Name: </label><input type="text" name="songName" required><br><br>
    <label>Volume (%): </label><input type="number" name="volume" min="0" max="200"><br><br>
    <label>Speed (0.5 - 2.0): </label><input type="number" step="0.1" name="speed" min="0.5" max="2.0"><br><br>
    <input type="submit" value="Apply Modifications">
</form>
</body>
</html>