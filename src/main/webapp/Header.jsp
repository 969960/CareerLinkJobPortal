<style>
/* Header / Navbar */
.navbar {
    background: linear-gradient(90deg, #0b4f8a, #0066cc);
    background-color:rgb(26, 79, 138);
    padding: 10px 25px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.25);
    font-family: 'Poppins', sans-serif;
}

/* Logo Image */
.navbar .logo img {
    height: 50px;
    width: auto;
    border-radius: 6px;
}

/* Nav menu */
.navbar ul {
    list-style: none;
    display: flex;
    gap: 28px;
    align-items: center;
    margin: 0;
    padding: 0;
}

.navbar ul li {
    position: relative;
}

.navbar ul li a {
    color: #fff;
    text-decoration: none;
    padding: 8px 14px;
    font-size: 15px;
    display: block;
    transition: all 0.3s ease;
    border-radius: 6px;
    font-weight: 500;
}

.navbar ul li a:hover {
    background-color: rgba(255,255,255,0.2);
    transform: scale(1.05);
}

/* Dropdown */
.navbar ul li ul {
    position: absolute;
    top: 100%;
    left: 0;
    background: #0b4f8a;
    display: none;
    min-width: 180px;
    border-radius: 6px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(0,0,0,0.25);
    z-index: 999;
}

.navbar ul li:hover ul {
    display: block;
}

.navbar ul li ul li a {
    padding: 12px 16px;
    font-size: 14px;
    border-bottom: 1px solid rgba(255,255,255,0.15);
}

.navbar ul li ul li a:hover {
    background: rgba(255,255,255,0.15);
}

/* Hamburger Menu */
.hamburger {
    display: none;
    flex-direction: column;
    cursor: pointer;
    gap: 5px;
}

.hamburger div {
    width: 28px;
    height: 3px;
    background-color: white;
    border-radius: 5px;
}

/* Mobile responsive */
@media (max-width: 768px) {
    .navbar ul {
        flex-direction: column;
        position: absolute;
        top: 68px;
        left: -100%;
        background: #0b4f8a;
        width: 100%;
        transition: left 0.3s ease;
        padding: 20px 0;
    }

    .navbar ul.show {
        left: 0;
    }

    .hamburger {
        display: flex;
    }

    .navbar ul li {
        width: 100%;
        text-align: center;
    }

    .navbar ul li ul {
        position: static;
        width: 100%;
        display: none;
        background: #07406e;
    }

    .navbar ul li:hover ul {
        display: block;
    }
}
.nacbar{
    background-color:rgb(26, 79, 138);
}
</style>

<nav class="navbar">
    <!-- Logo Image -->
    <a href="index.jsp" class="logo">
        <img src="comapnylogo-WHITE.png" alt="CareerLink Logo">
    </a>

    <!-- Hamburger Icon -->
    <div class="hamburger" onclick="toggleMenu()">
        <div></div>
        <div></div>
        <div></div>
    </div>

    <!-- Navigation Menu -->
    <ul id="nav-menu">
        <li><a href="index.jsp">Home</a></li>

        <li>
            <a href="#">See Jobs</a>
            <ul>
                <li><a href="#">IT Jobs</a></li>
                <li><a href="#">Government Jobs</a></li>
                <li><a href="#">Private Jobs</a></li>
            </ul>
        </li>

        <li><a href="AboutUs.jsp">About Us</a></li>
        <li><a href="Registration.jsp">New Registration</a></li>
        <li><a href="ContactUs.jsp">Contact</a></li>
    </ul>
</nav>

<script>
function toggleMenu() {
    const menu = document.getElementById('nav-menu');
    menu.classList.toggle('show');
}
</script>
