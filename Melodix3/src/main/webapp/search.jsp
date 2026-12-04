<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String keyword = request.getParameter("keyword");
    String dbUrl = "jdbc:mysql://localhost:3306/melodixdb";
    String dbUser = "root";
    String dbPass = "root";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Melodix | Search & Library</title>
  <style>
    /* Root Variables for light and dark theme */
    :root {
      --bg-gradient-start: #1db954;
      --bg-gradient-end: #1ed760;
      --light-bg: #f9f9f9;
      --dark-bg: #121212;
      --light-card-bg: #fff;
      --dark-card-bg: #1f1f1f;
      --text-light: #fff;
      --text-dark: #222;
      --btn-bg: #28a745;
      --btn-hover-bg: #218838;
      --btn-text: #fff;
      --header-color: #1db954;
      --shadow-light: rgba(0, 0, 0, 0.15);
      --shadow-dark: rgba(0, 0, 0, 0.7);
    }

    /* Animated gradient background */
    body {
      margin: 0; padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(-45deg, var(--bg-gradient-start), var(--bg-gradient-end), #0d9e2f, #24e886);
      background-size: 400% 400%;
      background-image: url('img/search.jpg');
      background-size: cover;
      animation: gradientBG 15s ease infinite;
      color: var(--text-dark);
      transition: background-color 0.4s, color 0.4s;
    }
    @keyframes gradientBG {
      0% {background-position:0% 50%;}
      50% {background-position:100% 50%;}
      100% {background-position:0% 50%;}
    }

    /* Dark mode */
    body.dark {
      background: #121212;
      color: var(--text-light);
    }

    /* Container */
    .container {
      max-width: 1000px;
      margin: 50px auto;
      background-color: var(--light-bg);
      padding: 30px 40px;
      border-radius: 16px;
      box-shadow: 0 8px 20px var(--shadow-light);
      transition: background-color 0.4s, color 0.4s;
    }
    body.dark .container {
      background-color: var(--dark-bg);
      box-shadow: 0 8px 25px var(--shadow-dark);
      color: var(--text-light);
    }

    h2 {
      text-align: center;
      font-size: 2.6rem;
      margin-bottom: 30px;
      color:#7B68EE;
      text-shadow: 1px 1px 2px rgba(0,0,0,0.25);
      user-select: none;
    }
    body.dark h2 {
      color: #E6E6FA;
    }

    /* Search box */
    .search-box {
      text-align: center;
      margin-bottom: 35px;
      position: relative;
    }
    input[type="text"] {
      width: 320px;
      max-width: 90%;
      padding: 14px 20px;
      font-size: 18px;
      border: 2px solid #6A5ACD;
      border-radius: 30px;
      outline: none;
      transition: border-color 0.3s;
    }
    input[type="text"]:focus {
      border-color: #6A5ACD;
      box-shadow: 0 0 8px #6A5ACD;
    }

    /* Songs grid */
    .songs-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit,minmax(280px,1fr));
      gap: 24px;
    }

    /* Song card */
    .song-card {
      background-color: var(--light-card-bg);
      border-radius: 14px;
      padding: 18px 24px;
      box-shadow: 0 5px 12px var(--shadow-light);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }
    body.dark .song-card {
      background-color: var(--dark-card-bg);
      box-shadow: 0 5px 20px var(--shadow-dark);
    }
    .song-card:hover {
      transform: scale(1.05);
      box-shadow: 0 10px 30px var(--shadow-dark);
      cursor: pointer;
    }

    .song-title {
      font-weight: 700;
      font-size: 1.3rem;
      margin: 0 0 8px 0;
      color: #6A5ACD;
    }
    body.dark .song-title {
      color: #1ed760;
    }

    .song-artist {
      font-weight: 500;
      font-size: 1rem;
      margin-bottom: 14px;
      color: #483D88s;
    }
    body.dark .song-artist {
      color: #bbb;
    }

    audio {
      width: 100%;
      border-radius: 12px;
      outline: none;
      margin-bottom: 14px;
    }

    /* Add to playlist button */
    .btn-add {
      background-color: #7B68EE;
      border: none;
      border-radius: 30px;
      padding: 10px 20px;
      font-weight: 600;
      font-size: 15px;
      color: var(--btn-text);
      text-decoration: none;
      text-align: center;
      user-select: none;
      transition: background-color 0.3s ease;
    }
    .btn-add:hover {
      background-color: #483D88;
      cursor: pointer;
    }

    /* No results message */
    .no-results {
      text-align: center;
      font-size: 1.4rem;
      margin-top: 40px;
      color: #e53935;
      animation: fadeIn 1.5s ease forwards;
      user-select: none;
    }
    body.dark .no-results {
      color: #ef9a9a;
    }

    @keyframes fadeIn {
      0% {opacity: 0;}
      100% {opacity: 1;}
    }

    /* Dark mode toggle button */
    .toggle-wrapper {
      position: fixed;
      top: 20px;
      right: 20px;
      z-index: 999;
      user-select: none;
    }
    .toggle-btn {
      background: #6A5ACD;
      border: none;
      border-radius: 30px;
      padding: 10px 22px;
      font-size: 14px;
      font-weight: 600;
      color: white;
      cursor: pointer;
      box-shadow: 0 5px 15px rgba(29,185,84,0.5);
      transition: background-color 0.4s ease;
    }
    .toggle-btn:hover {
      background-color: #1ed760;
    }
    body.dark .toggle-btn {
      background-color: #1ed760;
      box-shadow: 0 5px 15px rgba(30,215,96,0.8);
      color: #121212;
    }

    /* Responsive tweaks */
    @media(max-width: 480px) {
      h2 {
        font-size: 2rem;
      }
      .song-card {
        padding: 16px;
      }
      .btn-add {
        font-size: 14px;
        padding: 8px 16px;
      }
      .search-box input[type="text"] {
        width: 85%;
        font-size: 16px;
      }
    }
  </style>
</head>
<body>
  <div class="toggle-wrapper">
    <button class="toggle-btn" id="darkModeToggle" aria-label="Toggle Dark Mode">Dark Mode</button>
  </div>

  <div class="container">
    <h2>🎶 Melodix Song Search & Library</h2>

    <div class="search-box">
      <input id="liveSearch" type="text" placeholder="Live search by title or artist...">
    </div>

    <div class="songs-grid" id="songsGrid">
    <%
      // Prepare to fetch all or filtered songs from DB
      try {
          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection con = DriverManager.getConnection(dbUrl, dbUser, dbPass);
          PreparedStatement ps;
          if (keyword != null && !keyword.trim().isEmpty()) {
              ps = con.prepareStatement("SELECT title, artist, filepath FROM songs WHERE LOWER(title) LIKE ? OR LOWER(artist) LIKE ?");
              String kw = "%" + keyword.toLowerCase() + "%";
              ps.setString(1, kw);
              ps.setString(2, kw);
          } else {
              ps = con.prepareStatement("SELECT title, artist, filepath FROM songs");
          }

          ResultSet rs = ps.executeQuery();
          boolean found = false;
          while (rs.next()) {
              found = true;
              String title = rs.getString("title");
              String artist = rs.getString("artist");
              String filepath = rs.getString("filepath");
    %>
      <div class="song-card" data-title="<%= title.toLowerCase() %>" data-artist="<%= artist.toLowerCase() %>">
        <p class="song-title"><%= title %></p>
        <p class="song-artist">by <%= artist %></p>
       

   <button class="like-btn"
      onclick="toggleLike(this, '<%= title %>', '<%= artist %>', '<%= filepath %>')"
      data-title="<%= title %>" data-artist="<%= artist %>">🤍</button>
        
      <audio id="<%= title.replaceAll("\\s+", "") %>" controls preload="none" tabindex="0">

          <source src="<%= filepath %>" type="audio/mpeg" />
          Your browser does not support the audio element.
        </audio>
        <a href="playlist.jsp?title=<%= java.net.URLEncoder.encode(title, "UTF-8") %>&filepath=<%= java.net.URLEncoder.encode(filepath, "UTF-8") %>" class="btn-add">Add to Playlist</a>
      </div>
    <%
          }
          if (!found) {
    %>
      <p class="no-results">No songs found matching "<%= (keyword != null ? keyword : "") %>"</p>
    <%
          }
          rs.close();
          ps.close();
          con.close();
      } catch (Exception e) {
    %>
      <p class="no-results">Error loading songs: <%= e.getMessage() %></p>
    <%
      }
    %>
    </div>
  </div>

  <script>
    // Dark mode toggle
    const toggleBtn = document.getElementById('darkModeToggle');
    const body = document.body;
    toggleBtn.addEventListener('click', () => {
      body.classList.toggle('dark');
      toggleBtn.textContent = body.classList.contains('dark') ? 'Light Mode' : 'Dark Mode';
    });

    // Live search filter
    const liveSearch = document.getElementById('liveSearch');
    const songsGrid = document.getElementById('songsGrid');

    liveSearch.addEventListener('input', () => {
      const filter = liveSearch.value.toLowerCase();
      const cards = songsGrid.querySelectorAll('.song-card');

      let visibleCount = 0;
      cards.forEach(card => {
        const title = card.getAttribute('data-title');
        const artist = card.getAttribute('data-artist');
        if (title.includes(filter) || artist.includes(filter)) {
          card.style.display = 'flex';
          visibleCount++;
        } else {
          card.style.display = 'none';
        }
      });

      // Show no-results if nothing visible
      let noResultsEl = document.querySelector('.no-results');
      if (!noResultsEl) {
        noResultsEl = document.createElement('p');
        noResultsEl.classList.add('no-results');
        noResultsEl.textContent = 'No songs found matching "' + liveSearch.value + '"';
        songsGrid.parentNode.appendChild(noResultsEl);
      }
      if (visibleCount > 0) {
        noResultsEl.style.display = 'none';
      } else {
        noResultsEl.style.display = 'block';
      }
    });

    // Pre-fill live search input if keyword query param exists (for usability)
    window.addEventListener('DOMContentLoaded', () => {
      const urlParams = new URLSearchParams(window.location.search);
      const kw = urlParams.get('keyword') || '';
      liveSearch.value = kw;
      liveSearch.dispatchEvent(new Event('input'));
    });
  </script>
  <script>
  // Dark Mode Toggle
  document.getElementById("darkModeToggle").addEventListener("click", function () {
    document.body.classList.toggle("dark");
    this.textContent = document.body.classList.contains("dark") ? "Light Mode" : "Dark Mode";
  });

  // Live Filter
  const searchInput = document.getElementById("liveSearch");
  searchInput.addEventListener("input", function () {
    const keyword = this.value.toLowerCase();
    const cards = document.querySelectorAll(".song-card");
    cards.forEach(card => {
      const title = card.getAttribute("data-title");
      const artist = card.getAttribute("data-artist");
      if (title.includes(keyword) || artist.includes(keyword)) {
        card.style.display = "flex";
      } else {
        card.style.display = "none";
      }
    });
  });

  // Playback speed logic
  function setPlaybackSpeed(audioId, speed) {
    document.getElementById(audioId).playbackRate = parseFloat(speed);
  }

  // Like toggle
  function toggleLike(btn, title, artist, filePath) {
    const key = "melodix_favorites";
    let favorites = JSON.parse(sessionStorage.getItem(key)) || [];

    const song = { title, artist, filePath };

    const index = favorites.findIndex(s => s.title === title && s.artist === artist);
    if (index === -1) {
      favorites.push(song);
      showToast(`'${title}' added to favorites!`);
      btn.classList.add("liked");
      btn.innerHTML = "❤️";
    } else {
      favorites.splice(index, 1);
      showToast(`'${title}' removed from favorites!`);
      btn.classList.remove("liked");
      btn.innerHTML = "🤍";
    }

    sessionStorage.setItem(key, JSON.stringify(favorites));
  }

  function showToast(message) {
    const toast = document.createElement("div");
    toast.textContent = message;
    toast.style.cssText = `
      position: fixed; bottom: 30px; left: 50%; transform: translateX(-50%);
      background: #222; color: #fff; padding: 10px 20px; border-radius: 6px;
      box-shadow: 0 0 10px rgba(0,0,0,0.3); z-index: 9999; opacity: 0.95;
      animation: fadeout 3s forwards;
    `;
    document.body.appendChild(toast);
    setTimeout(() => toast.remove(), 3000);
  }

  // Optional: Preload liked status
  window.addEventListener("DOMContentLoaded", () => {
    const favs = JSON.parse(sessionStorage.getItem("melodix_favorites")) || [];
    favs.forEach(fav => {
      const btn = document.querySelector(`button[data-title="${fav.title}"][data-artist="${fav.artist}"]`);
      if (btn) {
        btn.classList.add("liked");
        btn.innerHTML = "❤️";
      }
    });
  });
</script>

<style>
  .speed-control, .like-btn {
    margin-top: 8px;
    display: inline-block;
  }
  .like-btn {
    font-size: 20px;
    cursor: pointer;
    background: transparent;
    border: none;
  }
  .like-btn.liked {
    color: red;
     .like-btn {
    font-size: 20px;
    background: none;
    border: none;
    cursor: pointer;
    margin-top: 5px;
  }

  .like-btn.liked {
    color: red;
  }

  @keyframes fadeout {
    0% { opacity: 1; }
    80% { opacity: 1; }
    100% { opacity: 0; }
  }

  .song-card {
    border: 1px solid #ccc;
    padding: 10px;
    margin: 12px;
    border-radius: 8px;
    background: #fafafa;
  }
  }
</style>
 
  
</body>
</html>
