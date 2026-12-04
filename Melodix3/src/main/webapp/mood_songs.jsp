<%@ page import="java.util.*" %>
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%
    String mood = (String) request.getAttribute("mood");
    List<Map<String, String>> songs = (List<Map<String, String>>) request.getAttribute("songs");
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= mood %> Songs</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Same background with dark overlay */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: 
                linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)),
                url('https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=1470&q=80') no-repeat center center fixed;
            background-size: cover;
            color: #eee;
            min-height: 100vh;
            padding: 30px 20px;
        }

        h2 {
            text-align: center;
            font-size: 3rem;
            margin-bottom: 40px;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.8);
        }

        .back-button-container {
            text-align: center;
            margin-bottom: 40px;
        }

        .back-button-container form button {
            background-color: #555;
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
            background-color: #777;
        }

        .song-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .song-card {
            background: rgba(30,144,255,0.15);
            border-radius: 16px;
            padding: 25px 20px 30px 20px;
            width: 320px;
            box-shadow: 0 6px 15px rgba(30,144,255,0.5);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            color: #eee;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .song-card:hover {
            transform: scale(1.07);
            box-shadow: 0 10px 25px rgba(30,144,255,0.8);
        }

        .song-title {
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 15px;
            text-align: center;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.7);
        }

        audio {
            width: 100%;
            border-radius: 12px;
            outline: none;
            margin-bottom: 18px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        .download-btn {
            padding: 10px 22px;
            background-color: #1e90ff;
            color: #fff;
            text-decoration: none;
            border-radius: 30px;
            font-weight: 600;
            box-shadow: 0 5px 15px rgba(30,144,255,0.6);
            transition: background-color 0.3s ease;
        }

        .download-btn:hover {
            background-color: #63a4ff;
        }

        .no-songs {
            text-align: center;
            margin-top: 60px;
            font-size: 1.5rem;
            color: #bbb;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.7);
        }

        @media (max-width: 768px) {
            .song-card {
                width: 90%;
            }

            h2 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <h2>Songs for your mood: <%= mood.toUpperCase() %></h2>

    <div class="back-button-container">
        <form action="mood.jsp" method="get">
            <button>⬅ Back to Mood Selection</button>
        </form>
    </div>

    <div class="song-container">
    <% if (songs != null && !songs.isEmpty()) {
        for (Map<String, String> song : songs) { %>
            <div class="song-card">
                <div class="song-title"><%= song.get("title") %></div>
                <audio controls preload="none">
                    <source src="<%= song.get("filepath") %>" type="audio/mpeg" />
                    Your browser does not support the audio element.
                </audio>
                <a href="<%= song.get("filepath") %>" class="download-btn" download>⬇ Download</a>
            </div>
    <%  }
    } else { %>
        </div>
        <div class="no-songs">😢 No songs found for this mood.</div>
    <% } %>
</body>
</html>
