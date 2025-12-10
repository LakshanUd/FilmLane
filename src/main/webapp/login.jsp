<%@ include file="header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | FilmLane</title>
    
    <style>
	    body {
	        background-color: #121619 !important;
            color: #fff;
	    }
	
	    .login-container {
	        max-width: 450px;
	        margin: auto;
	        padding: 60px 30px;
	        margin-top: 100px;
	        border-radius: 16px;
	        background: rgba(24, 26, 31, 0.5); /* translucent background */
	        box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
	        backdrop-filter: blur(12px);
	        -webkit-backdrop-filter: blur(12px);
	        border: 1px solid rgba(255, 255, 255, 0.12);
	    }
	
	    .login-container h2 {
	        text-align: center;
	        margin-bottom: 30px;
	        color: #f5c518;
	    }
	
	    .form-control {
	        background-color: rgba(0,0,0,0.3);
	        border: 1px solid #444;
	        color: #fff;
	    }
	
	    .form-control:focus {
	        border-color: #f5c518;
	        box-shadow: 0 0 5px #f5c518;
	        background-color: #fff;
	    }
	
	    .btn-login {
	        background-color: #f5c518;
	        color: #000;
	        font-weight: 600;
	    }
	
	    .btn-login:hover {
	        background-color: #d4af0c;
	    }
	
	    .bottom-text {
	        margin-top: 15px;
	        text-align: center;
	        font-size: 0.9rem;
	    }
	
	    .bottom-text a {
	        color: #f5c518;
	        text-decoration: none;
	        font-weight: 500;
	    }
	
	    .bottom-text a:hover {
	        text-decoration: underline;
	    }
	
	    .error-message {
	        color: #ff4c4c;
	        text-align: center;
	        margin-top: 10px;
	    }
	
	    .success-message {
	        color: #4CAF50;
	        text-align: center;
	        margin-top: 10px;
	    }
	
	    ::placeholder {
	        color: #ccc !important;
	        opacity: 1;
	    }
	
	    :-ms-input-placeholder {
	        color: #ccc !important;
	    }
	
	    ::-ms-input-placeholder {
	        color: #ccc !important;
	    }
	</style>

</head>
<body>

<div class="login-container">
    <h2>Sign In to FilmLane</h2>
	<%
	    if ("GET".equalsIgnoreCase(request.getMethod())) {
	        String referrer = request.getHeader("referer");
	        if (referrer != null && !referrer.contains("login")) {
	            session.setAttribute("prevPage", referrer);
	        }
	    }
	%>		
    <form action="login" method="post">
        <div class="mb-3">
            <input type="text" class="form-control" name="username" placeholder="Username or Email" required>
        </div>

        <div class="mb-3">
            <input type="password" class="form-control" name="password" placeholder="Password" required>
        </div>

        <div class="d-grid">
            <button type="submit" class="btn btn-login">Login</button>
        </div>
    </form>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <p class="error-message"><%= request.getAttribute("errorMessage") %></p>
    <% } %>

    <% if (request.getParameter("registerSuccess") != null) { %>
        <p class="success-message">Registration successful! You can now log in.</p>
    <% } %>

    <div class="bottom-text">
        Don’t have an account? <a href="register.jsp">Register here</a>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script src="JS/bootstrap.bundle.min.js"></script>
</body>
</html>
