<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Select Mood</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Background image with dark overlay */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: 
                linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?auto=format&fit=crop&w=1470&q=80') no-repeat center center fixed;
            background-size: cover;
            color: #eee;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
            padding: 20px;
            text-align: center;
        }

        h2 {
            font-size: 3rem;
            margin-bottom: 40px;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.8);
        }

        form {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            max-width: 900px;
            width: 100%;
        }

        button {
            background-color: #1e90ff;
            border: none;
            border-radius: 30px;
            padding: 18px 36px;
            font-size: 1.2rem;
            font-weight: 600;
            color: #fff;
            cursor: pointer;
            box-shadow: 0 5px 15px rgba(30,144,255,0.5);
            transition: background-color 0.3s ease, transform 0.3s ease;
            min-width: 280px;
        }

        button:hover {
            background-color: #63a4ff;
            transform: scale(1.07);
            box-shadow: 0 8px 20px rgba(99,164,255,0.7);
        }

        .nav-button {
            margin-top: 45px;
            background-color: #555;
            min-width: 160px;
        }

        .nav-button:hover {
            background-color: #777;
        }

        @media (max-width: 600px) {
            h2 {
                font-size: 2rem;
                margin-bottom: 30px;
            }
            button {
                font-size: 1rem;
                padding: 14px 24px;
                min-width: 90%;
            }
            .nav-button {
                min-width: 90%;
            }
        }
    </style>
</head>
<body>
    <h2>🎧 What's Your Mood Today?</h2>
    <form action="MoodServlet" method="post">
        <button type="submit" name="mood" value="pop">😊 Happy? Listen to Pop Songs</button>
        <button type="submit" name="mood" value="soulful">😢 Feeling Sad? Soulful Melodies</button>
        <button type="submit" name="mood" value="romance">❤️ Romance in the Air? Romantic Songs</button>
        <button type="submit" name="mood" value="dance">💃 Dance Mood? Set the Stage on Fire</button>
    </form>

    <form action="welcome.jsp" method="get">
        <button class="nav-button">⬅ Back to Dashboard</button>
    </form>
</body>
</html>
