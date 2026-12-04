<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Melodix - Music Library</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(to right, #fdfbfb, #ebedee);
      transition: background 0.4s ease, color 0.4s ease;
    }

    header {
      background-color: #1db954;
      padding: 20px;
      color: white;
      text-align: center;
      font-size: 2rem;
      font-weight: bold;
      position: sticky;
      top: 0;
    }

    .controls {
      display: flex;
      justify-content: space-between;
      padding: 15px 30px;
      flex-wrap: wrap;
    }

    .search-bar input {
      padding: 10px;
      width: 250px;
      border-radius: 25px;
      border: 1px solid #ccc;
    }

    .toggles button {
      margin: 0 10px;
      padding: 10px 20px;
      border: none;
      border-radius: 20px;
      background: #1db954;
      color: white;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    .toggles button:hover {
      background: #14833b;
    }

    .library {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
      gap: 20px;
      padding: 30px;
    }

    .song-card {
      background: white;
      border-radius: 15px;
      box-shadow: 0 6px 18px rgba(0,0,0,0.1);
      padding: 20px;
      transition: transform 0.3s ease;
      position: relative;
    }

    .song-card:hover {
      transform: scale(1.03);
    }

    .song-card h3 {
      margin: 0;
      font-size: 1.2rem;
    }

    .like-btn {
      position: absolute;
      top: 10px;
      right: 15px;
      background: transparent;
      border: none;
      font-size: 1.4rem;
      color: #ccc;
      cursor: pointer;
      transition: color 0.3s;
    }

    .like-btn.liked {
      color: #e74c3c;
    }

    .dark-mode {
      background: #1e1e1e;
      color: #eee;
    }

    .dark-mode .song-card {
      background: #2c2c2c;
      color: #fff;
    }

    .dark-mode header {
      background-color: #444;
    }

    .toast {
      position: fixed;
      bottom: 30px;
      right: 30px;
      background-color: #1db954;
      color: white;
      padding: 14px 24px;
      border-radius: 8px;
      box-shadow: 0 6px 12px rgba(0,0,0,0.2);
      opacity: 0;
      transition: opacity 0.5s ease;
      z-index: 999;
    }

    .toast.show {
      opacity: 1;
    }
  </style>
</head>
<body>
  <header>🎵 Melodix Music Library</header>

  <div class="controls">
    <div class="search-bar">
      <input type="text" id="searchInput" placeholder="Search songs..." onkeyup="filterSongs()" />
    </div>
    <div class="toggles">
      <button onclick="toggleShuffle()">🔀 Shuffle</button>
      <button onclick="toggleRepeat()">🔁 Repeat</button>
      <button onclick="toggleDarkMode()">🌙 Dark Mode</button>
    </div>
  </div>

  <div class="library" id="library">
    <!-- Sample song cards -->
    <div class="song-card">
      <button class="like-btn" onclick="toggleLike(this)">❤️</button>
      <h3>Perfect</h3>
      <p>by Ed Sheeran</p>
    </div>
    <div class="song-card">
      <button class="like-btn" onclick="toggleLike(this)">❤️</button>
      <h3>Blinding Lights</h3>
      <p>by The Weeknd</p>
    </div>
    <div class="song-card">
      <button class="like-btn" onclick="toggleLike(this)">❤️</button>
      <h3>Levitating</h3>
      <p>by Dua Lipa</p>
    </div>
    <!-- Add more cards as needed -->
  </div>

  <div class="toast" id="toast">This is a toast message</div>

  <script>
    function toggleLike(button) {
      button.classList.toggle("liked");
      showToast(button.classList.contains("liked") ? "Added to Favorites 💖" : "Removed from Favorites 💔");
    }

    function toggleShuffle() {
      showToast("Shuffle Mode Activated 🔀");
    }

    function toggleRepeat() {
      showToast("Repeat Mode Activated 🔁");
    }

    function toggleDarkMode() {
      document.body.classList.toggle("dark-mode");
      showToast("Dark Mode Toggled 🌙");
    }

    function showToast(message) {
      const toast = document.getElementById("toast");
      toast.textContent = message;
      toast.classList.add("show");
      setTimeout(() => toast.classList.remove("show"), 2500);
    }

    function filterSongs() {
      const query = document.getElementById("searchInput").value.toLowerCase();
      const cards = document.querySelectorAll(".song-card");
      cards.forEach(card => {
        const title = card.querySelector("h3").textContent.toLowerCase();
        card.style.display = title.includes(query) ? "block" : "none";
      });
    }
  </script>
</body>
</html>
