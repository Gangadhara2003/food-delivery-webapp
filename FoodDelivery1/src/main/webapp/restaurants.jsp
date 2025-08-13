<%@ page import="java.util.List" %>
<%@ page import="com.tap.model.Restaurant" %>
<%@ page import="com.tap.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    User user = (User) session.getAttribute("user");
    List<Restaurant> allRestaurants = (List<Restaurant>) request.getAttribute("restaurantList");
    String searchQuery = (String) request.getAttribute("searchQuery");
    int initialDisplayCount = (searchQuery != null && !searchQuery.isEmpty()) ? (allRestaurants != null ? allRestaurants.size() : 0) : 8;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodieFinds - Your Next Meal Awaits</title>
    <link rel="stylesheet" href="styleMain.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;700&display=swap" rel="stylesheet">
</head>
<body>
    <header>
        <div class="header-content">
            <h1 class="logo">FoodieFinds</h1>
            <form action="search" method="get" class="search-container">
                <svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                <input type="text" name="query" placeholder="Search for restaurants..." value="<%= searchQuery != null ? searchQuery : "" %>">
            </form>
            <nav class="header-nav">
                <% if (user != null) { %>
                    <a href="user-profile" class="nav-item"><span>Welcome, <%= user.getName().split(" ")[0] %></span></a>
                    <a href="logout" class="nav-item"><span>Logout</span></a>
                <% } else { %>
                    <a href="login.jsp" class="nav-item"><span>Sign In</span></a>
                <% } %>
                <a href="cart" class="nav-item cart-link"><span>Cart</span></a>
                
                <button class="theme-switcher" id="themeSwitcher" aria-label="Toggle theme">
                    <svg id="theme-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>
                    </svg>
                </button>
            </nav>
        </div>
    </header>

    <main>
        <% if (searchQuery != null && !searchQuery.isEmpty()) { %>
            <h2>Showing results for "<%= searchQuery %>"</h2>
        <% } else { %>
            <h2>Top Restaurants Near You</h2>
        <% } %>
        
        <div class="restaurant-grid">
            <%
                if (allRestaurants != null && !allRestaurants.isEmpty()) {
                    int counter = 0;
                    for (Restaurant r : allRestaurants) {
                    String visibilityClass = (counter >= initialDisplayCount) ? "hidden" : "";
            %>
            <a href="menu?restaurantId=<%= r.getRestaurantId() %>" class="restaurant-card <%= visibilityClass %>">
                <img src="<%= r.getImageUrl() %>" alt="<%= r.getName() %>" onerror="this.onerror=null;this.src='https://placehold.co/400x250/cccccc/ffffff?text=Image+Not+Found';">
                <div class="card-content">
                    <h3><%= r.getName() %></h3>
                    <p class="description"><%= r.getDescription() %></p>
                    <div class="info-row">
                        <span class="rating">⭐ <%= r.getRating() %></span>
                        <span class="eta"><%= r.getEta() %></span>
                    </div>
                </div>
            </a>
            <%
                    counter++;
                    }
                } else {
            %>
                <p>No restaurants found. Please try a different search or check back later.</p>
            <%
                }
            %>
        </div>

        <% if (searchQuery == null && allRestaurants != null && allRestaurants.size() > initialDisplayCount) { %>
        <div class="load-more-container">
            <button id="loadMoreBtn">Load More</button>
        </div>
        <% } %>
    </main>
    
    <footer>
        <div class="footer-content">
            <h3>Contact Me</h3>
            <p>If you have any questions or want to collaborate, feel free to reach out!</p>
            <div class="social-links">
                 <a href="https://www.linkedin.com/in/gangadhara-k-s-563142286?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app" aria-label="LinkedIn"><svg viewBox="0 0 24 24"><path fill="currentColor" d="M19 3a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h14m-.5 15.5v-5.3a3.26 3.26 0 0 0-3.26-3.26c-.85 0-1.84.52-2.32 1.3v-1.11h-3.06v8.37h3.06v-4.57c0-1.21.37-2.22 1.62-2.22c1.24 0 1.38 1.01 1.38 2.22v4.57h3.08M6.88 8.56a1.68 1.68 0 0 0 1.68-1.68c0-.93-.75-1.69-1.68-1.69a1.69 1.69 0 0 0-1.69 1.69c0 .93.76 1.68 1.69 1.68m-1.56 2.05h3.12v8.37H5.32v-8.37Z"/></svg></a>
                <a href="https://github.com/Gangadhara2003" aria-label="GitHub"><svg viewBox="0 0 24 24"><path fill="currentColor" d="M12 2A10 10 0 0 0 2 12c0 4.42 2.87 8.17 6.84 9.5.5.09.68-.22.68-.48v-1.7c-2.78.6-3.37-1.34-3.37-1.34-.46-1.16-1.11-1.47-1.11-1.47-.91-.62.07-.6.07-.6 1 .07 1.53 1.03 1.53 1.03.89 1.53 2.34 1.09 2.91.83.09-.65.35-1.09.63-1.34-2.22-.25-4.55-1.11-4.55-4.95 0-1.09.39-1.98 1.03-2.68-.1-.25-.45-1.27.1-2.65 0 0 .84-.27 2.75 1.02A9.56 9.56 0 0 1 12 6.8a9.56 9.56 0 0 1 2.59.34c1.91-1.29 2.75-1.02 2.75-1.02.55 1.38.2 2.4.1 2.65.64.7 1.03 1.59 1.03 2.68 0 3.85-2.34 4.7-4.57 4.95.36.31.68.92.68 1.85v2.74c0 .27.18.58.69.48A10 10 0 0 0 22 12C22 6.48 17.52 2 12 2Z"/></svg></a>
                <a href="mailto:gangadharaks2003@gmail.com" aria-label="Email"><svg viewBox="0 0 24 24"><path fill="currentColor" d="M22 6c0-1.1-.9-2-2-2H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V6zm-2 0l-8 5l-8-5h16zm0 12H4V8l8 5l8-5v10z"/></svg></a>
            </div>
        </div>
    </footer>   

    <script>
        // JavaScript for Theme Switching and Persistence
        const themeSwitcher = document.getElementById('themeSwitcher');
        const body = document.body;
        const themeIcon = document.getElementById('theme-icon');
        
        const sunIcon = `<path d="M12 1v2"></path><path d="M12 21v2"></path><path d="M4.22 4.22l1.42 1.42"></path><path d="M18.36 18.36l1.42 1.42"></path><path d="M1 12h2"></path><path d="M21 12h2"></path><path d="M4.22 19.78l1.42-1.42"></path><path d="M18.36 5.64l1.42-1.42"></path><circle cx="12" cy="12" r="5"></circle>`;
        const moonIcon = `<path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>`;

        const applyTheme = (theme) => {
            if (theme === 'dark') {
                body.classList.add('dark-mode');
                themeIcon.innerHTML = sunIcon;
            } else {
                body.classList.remove('dark-mode');
                themeIcon.innerHTML = moonIcon;
            }
        };

        let currentTheme = localStorage.getItem('theme') || 'light';
        applyTheme(currentTheme);

        themeSwitcher.addEventListener('click', () => {
            currentTheme = body.classList.contains('dark-mode') ? 'light' : 'dark';
            localStorage.setItem('theme', currentTheme);
            applyTheme(currentTheme);
        });

        // JavaScript for "Load More" button
        document.addEventListener('DOMContentLoaded', () => {
            const loadMoreBtn = document.getElementById('loadMoreBtn');
            if(loadMoreBtn) {
                loadMoreBtn.addEventListener('click', function() {
                    const hiddenCards = document.querySelectorAll('.restaurant-card.hidden');
                    const cardsToShow = 4;
                    for (let i = 0; i < cardsToShow && i < hiddenCards.length; i++) {
                        hiddenCards[i].classList.remove('hidden');
                    }
                    if (document.querySelectorAll('.restaurant-card.hidden').length === 0) {
                        this.style.display = 'none';
                    }
                });
            }
        });
    </script>
</body>
</html>
