<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Dashboard - Melodix</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            background: linear-gradient(to right, #d9afd9, #97d9e1);
            background-image: url('img/dashboard.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background-color: rgba(255, 255, 255, 0.92);
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
            width: 90%;
            max-width: 550px;
        }

        h2 {
            color: #6c5ce7;
            font-size: 28px;
            margin-bottom: 10px;
        }

        p {
            color: #555;
            font-size: 16px;
        }

        .links a {
            display: inline-block;
            margin: 10px;
            padding: 12px 20px;
            font-size: 15px;
            text-decoration: none;
            background-color: #6c5ce7;
            color: white;
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }

        .links a:hover {
            background-color: #4b39c4;
        }

        .logo {
            font-size: 40px;
            margin-bottom: 20px;
            color: #6c5ce7;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">🎵 Melodix</div>
        <h2>Welcome, <%= name %>!</h2>
        <p>This is your personal music dashboard.</p>
        <div class="links">
            <a href="search.jsp">🔍 Search Songs</a>
            <a href="playlist.jsp">🎶 My Playlist</a>
            <a href="aboutus.html">ℹ️ About Us</a>
            <a href="index.html">🚪 Logout</a>
            <a href="playlist.jsp">📤 download a song</a>
           <a href="mood.jsp" class="btn">🎵 Search Songs by Mood</a>

        </div>
    </div>
</body>
</html>
