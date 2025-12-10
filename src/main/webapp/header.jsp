<%@ page session="true" %>
<%@ page import="model.User" %>

<%
    User users = (User) session.getAttribute("loggedUser");
%>

<link rel="icon" href="img/favicon.svg" type="image/png">

<!-- Bootstrap CSS -->

<link rel="stylesheet" href="CSS/bootstrap.min.css">

<style>
    .navbar-custom {
	    position: relative;
	    background-color: #121619 !important;
	    padding: 25px 40px;
	    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
	    border-bottom: 1px solid #ddd;
	    z-index: 1;
	    overflow: hidden;
	}
	
	.navbar-custom::before {
	    content: '';
	    position: absolute;
	    top: 0; left: 0; right: 0; bottom: 0;
	    background-image: url('img/bg-login.jpg');
	    background-size: cover;
	    background-position: center;
	    opacity: 0.25;
	    z-index: -1;
	}

    .navbar-brand img {
        height: 48px;
    }
    .nav-link {
        color: #fff !important;
        font-weight: 600;
        margin-right: 20px;
    }
    .nav-link:hover {
        color: #f5c518 !important;
    }
    .btn-signin {
        border: 2px solid #f5c518;
        color: #fff;
        background: transparent;
        padding: 6px 18px;
        border-radius: 20px;
        font-weight: 600;
    }
    .btn-signin:hover {
        background-color: #f5c518;
        color: #000;
    }
    .dropdown-menu {
        min-width: auto;
    }
    #profile {
    	font-weight: 600;
    }
    #profile:hover {
    	color: #f5c518 !important;
    }
</style>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container-fluid">
        <!-- Logo -->
        <a class="navbar-brand d-flex align-items-center" href="home.jsp">
            <img src="img/logo.svg" alt="FilmLane Logo" class="me-2">
        </a>

        <!-- Navbar Toggle (for mobile) -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent"
            aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Navigation Menu -->
        <div class="collapse navbar-collapse justify-content-center" id="navbarContent">
            <ul class="navbar-nav mx-auto">
                <li class="nav-item"><a class="nav-link" href="home.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="list-movies.jsp">Watch Now</a></li>
                <li class="nav-item"><a class="nav-link" href="subscription.jsp">Our Plans</a></li>                
                <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
                <li class="nav-item"><a class="nav-link" href="contactus.jsp">Contact Us</a></li>
            </ul>
        </div>

        <!-- Right side -->
        <div class="d-flex align-items-center">
            <% if (users != null) { %>
                <a href="profile.jsp" class="text-white me-3 text-decoration-none" id="profile">|&nbsp;&nbsp;&nbsp;&nbsp;<%= users.getFullName() %>&nbsp;&nbsp;&nbsp;&nbsp;|</a>

                <a class="btn btn-signin" href="logout" onclick="return confirm('Are you sure you want to log out?');">Logout</a>
            <% } else { %>
                <a href="login.jsp" class="btn btn-signin">Sign In</a>
            <% } %>
        </div>
    </div>
</nav>

<!-- Bootstrap JS -->
<script src="JS/bootstrap.bundle.min.js"></script>
