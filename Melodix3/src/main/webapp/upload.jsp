<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Upload Song - Melodix</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #8360c3, #2ebf91);
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .upload-box {
            background: rgba(0, 0, 0, 0.6);
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 0 20px rgba(0,0,0,0.5);
        }
        input[type="file"], input[type="submit"] {
            padding: 10px;
            margin: 15px;
            border-radius: 8px;
            font-size: 16px;
        }
        input[type="submit"] {
            background: #00b894;
            color: white;
            border: none;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #00a17a;
        }
    </style>
</head>
<body>
    <div class="upload-box">
    <% String msg = (String) request.getAttribute("message"); %>
<% if (msg != null) { %>
    <p style="color: #fffa65; font-weight: bold;"><%= msg %></p>
<% } %>
    
        <h2>📤 Upload a New Song</h2>
        <form action="UploadServlet" method="post" enctype="multipart/form-data">
            <input type="file" name="songFile" accept="audio/*" required><br>
            <input type="submit" value="Upload Song">
        </form>
    </div>
    <% if (msg != null && msg.contains("successfully")) {
    String[] parts = msg.split(": ");
    if (parts.length > 1) {
        String fileName = parts[1];
%>
    <p>
        🎧 <a href="uploaded_songs/<%= fileName %>" target="_blank" style="color: #81ecec;">Click here to listen</a>
    </p>
<%  }
} %>
    
</body>
</html>
