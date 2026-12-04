<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Register - Melodix</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('img/r3.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            width: 90%;
            max-width: 400px;
        }

        h2 {
            text-align: center;
            color: #000080;
            margin-bottom: 25px;
            font-size: 2rem;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
        }

        input[type="submit"] {
            background-color:  #000080;
            color: white;
            padding: 14px;
            border: none;
            font-size: 16px;
            border-radius: 8px;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #0000CD;
        }

        .link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }

        .link a {
            color: #000080;
            text-decoration: none;
        }

        .error-message {
            color: red;
            text-align: center;
            font-size: 14px;
            margin-top: 10px;
        }

        .success-message {
            color: green;
            text-align: center;
            font-size: 14px;
            margin-top: 10px;
        }
    </style>

    <script>
        function validateForm() {
            const name = document.forms["regForm"]["name"].value.trim();
            const email = document.forms["regForm"]["email"].value.trim();
            const password = document.forms["regForm"]["password"].value.trim();
            const emailPattern = /^[^ ]+@[^ ]+\.[a-z]{2,3}$/;

            if (name.length < 3) {
                alert("Name must be at least 3 characters.");
                return false;
            }

            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address.");
                return false;
            }

            if (password.length < 6) {
                alert("Password must be at least 6 characters.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
<div class="form-container">
    <h2>Create Account</h2>
    <form name="regForm" method="post" action="RegisterServlet" onsubmit="return validateForm();">
        <input type="text" name="name" placeholder="Full Name" required><br>
        <input type="email" name="email" placeholder="Email" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <input type="submit" value="Register">
    </form>

    <div class="link">
        Already have an account? <a href="login.jsp">Login</a>
    </div>

    <% if (request.getAttribute("message") != null) { %>
        <p class="success-message"><%= request.getAttribute("message") %></p>
    <% } %>
</div>
</body>
</html>
