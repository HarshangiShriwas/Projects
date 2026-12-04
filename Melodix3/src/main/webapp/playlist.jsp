<%@ page import="java.util.*, java.net.URLDecoder" %>
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<%
    Map<String, String> playlist = (Map<String, String>) session.getAttribute("playlistMap");
    if (playlist == null) {
        playlist = new LinkedHashMap<>();
        session.setAttribute("playlistMap", playlist);
    }

    String newTitle = request.getParameter("title");
    String newFilepath = request.getParameter("filepath");
    String message = "";

    if (newTitle != null && newFilepath != null 
        && !newTitle.trim().isEmpty() && !newFilepath.trim().isEmpty()) {
        newTitle = URLDecoder.decode(newTitle, "UTF-8");
        newFilepath = URLDecoder.decode(newFilepath, "UTF-8");

        if (!playlist.containsKey(newTitle)) {
            playlist.put(newTitle, newFilepath);
            message = "🎶 \"" + newTitle + "\" added to your playlist.";
        }
    }

    String removeTitle = request.getParameter("removeTitle");
    if (removeTitle != null && playlist.containsKey(removeTitle)) {
        playlist.remove(removeTitle);
        message = "❌ \"" + removeTitle + "\" removed from your playlist.";
    }

    if ("clear".equals(request.getParameter("action"))) {
        playlist.clear();
        message = "🗑️ Playlist cleared.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Playlist - Melodix</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
    <style>
        /* ... your existing CSS styles ... (same as before) */
        body {
            font-family: 'Montserrat', sans-serif;
            margin: 0;
            padding: 0;
            background: url('img/pl1.jpg') no-repeat center center fixed;
            background-size: cover;
            color: #333;
            transition: background-color 0.3s, color 0.3s;
        }
        .dark-mode {
            background-color: #111;
            color: #eee;
        }
        .container {
            width: 90%;
            max-width: 900px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.85);
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            transition: background 0.3s, color 0.3s;
        }
        body.dark-mode .container {
            background: rgba(20, 20, 20, 0.8);
            color: #eee;
        }
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        .top-bar h2 {
            margin: 0;
        }
        .btn {
            background-color: #483D8B;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            transition: background-color 0.3s ease;
            border: none;
            cursor: pointer;
            font-weight: 600;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .danger {
            background-color: #C71585;
        }
        .danger:hover {
            background-color: #c82333;
        }
        .playlist-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .playlist-table th, .playlist-table td {
            padding: 14px 12px;
            text-align: center;
            border: 1px solid #e0e0e0;
        }
        .playlist-table th {
            background-color: #483D8B;
            color: white;
        }
        .playlist-table td {
            background-color: #f9f9f9;
        }
        .playlist-table tr:hover td {
            background-color: #eef6ff;
        }
        body.dark-mode .playlist-table th {
            background-color: #0056b3;
        }
        body.dark-mode .playlist-table td {
            background-color: rgba(255, 255, 255, 0.05);
            color: #eee;
        }
        audio {
            width: 200px;
            outline: none;
            border-radius: 4px;
        }
        .empty-message {
            text-align: center;
            color: #555;
            font-size: 16px;
            padding: 20px;
        }
        .message {
            text-align: center;
            color: #2d2d2d;
            font-size: 16px;
            margin-bottom: 15px;
        }
        body.dark-mode .message {
            color: #aaf0d1;
        }
        .actions {
            text-align: right;
            margin-top: -10px;
        }
        .mode-toggle {
            position: fixed;
            top: 20px;
            right: 20px;
            background-color: #333;
            color: #fff;
            border: none;
            border-radius: 50px;
            padding: 10px 15px;
            cursor: pointer;
            font-size: 16px;
            z-index: 1000;
            transition: background 0.3s;
        }
        .mode-toggle:hover {
            background-color: #111;
        }
        /* Style for favorite songs container */
        #favoritesContainer .song-card {
            border: 1px solid #483D8B;
            padding: 15px;
            margin: 10px 0;
            border-radius: 8px;
            background: #f0f0ff;
        }
        body.dark-mode #favoritesContainer .song-card {
            background: #222244;
            border-color: #aaf0d1;
        }
         .back-button-container form button {
            background-color: #663399;
            border: none;
            border-radius: 30px;
            padding: 14px 30px;
            font-size: 1.1rem;
            color: #eee;
            cursor: pointer;
            box-shadow: 0 5px 15px rgba(0,0,0,0.5);
            transition: background-color 0.3s ease;
            min-width: 180px;
        }

        .back-button-container form button:hover {
            background-color: #9370DB;
        }
    </style>
</head>
<body>
     <button class="mode-toggle" onclick="toggleDarkMode()">🌙 Dark Mode</button>

    <div class="container">
        <div class="top-bar">
            <h2>🎵 Your Playlist</h2>
            <a href="search.jsp" class="btn">+ Add More Songs</a>
        </div>

        <% if (!message.isEmpty()) { %>
            <div class="message"><%= message %></div>
        <% } %>

        <% if (!playlist.isEmpty()) { %>
            <div class="actions">
                <form method="post" action="playlist.jsp" style="display:inline;">
                    <input type="hidden" name="action" value="clear" />
                    <button type="submit" class="btn danger">🗑️ Clear Playlist</button>
                </form>
            </div>

            <table class="playlist-table">
                <tr>
                    <th>Song Title</th>
                    <th>Play</th>
                   
                    <th>Download</th>
                    <th>Remove</th>
                </tr>
                <%
                    for (Map.Entry<String, String> entry : playlist.entrySet()) {
                        String title = entry.getKey().replace("\"", "&quot;");
                        String filepath = entry.getValue().replace("\"", "&quot;");
                %>
                <tr>
                    <td><%= title %></td>
                    <td>
                       <audio controls>
  <source src="audio/findingher.mp3" type="audio/mpeg">
</audio>
                    </td>
                   
                    <td>
                        <button class="btn" onclick='downloadSong("<%= filepath %>", "<%= title %>")'>⬇️ Download</button>
                    </td>
                    <td>
                        <form method="post" action="playlist.jsp" style="margin:0;">
                            <input type="hidden" name="removeTitle" value="<%= title %>" />
                            <button type="submit" class="btn danger">Remove</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>

           
            <div id="downloadMessage" style="margin-top:15px; font-weight: 600; color: green;"></div>
        <% } else { %>
            <p class="empty-message">Your playlist is empty. Add songs from the search page 🎧</p>
        <% } %>
         <div class="back-button-container">
        <form action="welcome.jsp" method="get">
            <button>⬅ Back to Dashboard</button>
        </form>
    </div>
    </div>
   

    <script>
    function toggleDarkMode() {
        document.body.classList.toggle("dark-mode");
    }

    window.onload = function () {
        updateLikeButtons();
      
    };

  
  

    // ✅ Download song from src
    function downloadSong(filepath, title) {
        const link = document.createElement("a");
        link.href = filepath;
        link.download = title + ".mp3";
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);

        // Optional: Show message
        const msg = document.getElementById("downloadMessage");
        msg.textContent = "⬇️ \"" + title + "\" is downloading...";
        setTimeout(() => msg.textContent = "", 3000);
    }
</script>

</body>
</html>
