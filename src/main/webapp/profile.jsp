<%@ page session="true" %>
<%@ page import="model.User" %>
<%@ include file="header.jsp" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile - FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .custom-pills .nav-link {
		    background-color: #1e1e1e;
		    color: #fff;
		    border-radius: 8px;
		    margin-bottom: 12px;
		    padding: 14px 20px;
		    font-size: 1rem;
		    font-weight: 500;
		    transition: all 0.3s ease;
		    box-shadow: 0 2px 8px rgba(0,0,0,0.3);
		    display: flex;
		    align-items: center;
		    height: 52px;
		}
		
		.custom-pills .nav-link:hover {
		    background-color: #2a2a2a;
		    color: #f5c518;
		    transform: translateX(4px);
		}
		
		.custom-pills .nav-link.active {
		    background-color: #f5c518;
		    color: #000;
		    font-weight: bold;
		    box-shadow: 0 4px 10px rgba(0,0,0,0.4);
		}
		
		.custom-pills .nav-link.active:hover {
		    color: #2a2a2a;
		    background-color: #2a2a2a;
		    transition: all 0.3s ease;
		}



        .tab-content {
            background-color: #181a1f;
            padding: 30px;
            border-radius: 10px;
        }

        .info-label {
            font-weight: 600;
        }

        .section-box {
            background-color: #1e1e1e;
	        padding: 20px 25px;
	        border-radius: 12px;
	        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.4);
	        margin-top: 50px;
	        margin-bottom: 30px;
	        transition: all 0.3s ease-in-out;
        }

        .section-box h5 {
            color: #f5c518;
	        margin-bottom: 16px;
	        font-size: 1.3rem;
	        border-bottom: 1px solid #444;
	        padding-bottom: 6px;
        }

        .btn-logout {
            background-color: #f5c518;
            border: none;
            color: #000;
            font-weight: 600;
            margin-top: 20px;
        }

        .btn-logout:hover {
            background-color: #e4b900;
        }
        .container {
        	margin-top: 80px;	
        }
        
        .nav-items {
        list-style: none;
        padding: 0;
        margin: 0;
	    }
	
	    .nav-items li {
	        margin-bottom: 12px;
	    }
	
	    .nav-items a {
	        display: block;
	        background-color: #2a2a2a;
	        color: #fff;
	        text-decoration: none;
	        padding: 12px 18px;
	        border-radius: 8px;
	        transition: background-color 0.25s, transform 0.25s;
	        font-weight: 500;
	        letter-spacing: 0.3px;
	        position: relative;
	        margin: 5px 0;
	    }
	
	    .nav-items a::before {
	        position: absolute;
	        left: 16px;
	        font-size: 1rem;
	        top: 50%;
	        transform: translateY(-50%);
	    }
	
	    .nav-items a:hover {
	        background-color: #3a3a3a;
	        transform: translateX(4px);
	        color: #f5c518;
	    }
    </style>
</head>
<body>

<div class="container">
    <div class="row">
    
        <!-- Sidebar -->        
		<div class="col-md-3 mb-4">
		    <div class="nav flex-column nav-pills custom-pills" id="v-pills-tab" role="tablist">
		        <a class="nav-link active" id="v-pills-profile-tab" data-bs-toggle="pill" href="#v-pills-profile" role="tab">
		            Dashboard
		        </a>
		        <a class="nav-link" id="v-pills-settings-tab" data-bs-toggle="pill" href="#v-pills-settings" role="tab">
		         	Settings
		        </a>
		        <a class="nav-link" href="logout" onclick="return confirm('Are you sure you want to log out?');">
		            Logout
		        </a>
		    </div>
		</div>


        <!-- Content -->
        <div class="col-md-9">
            <div class="tab-content" id="v-pills-tabContent">
                <!-- Profile Tab -->
                <div class="tab-pane fade show active" id="v-pills-profile" role="tabpanel">
                    <h4>Welcome, <%= loggedUser.getFullName() %></h4>
                    <p><span class="info-label">Username:</span> <%= loggedUser.getUsername() %></p>
                    <p><span class="info-label">Full Name:</span> <%= loggedUser.getFullName() %></p>
                    <p><span class="info-label">Email:</span> <%= loggedUser.getEmail() %></p>
                    

                    <%-- Admin Panel --%>
                    <% if ("admin".equalsIgnoreCase(loggedUser.getRole())) { %>
                        <div class="section-box">
                            <h5>Admin Panel</h5>
                            <ul>
                            	<li class="nav-items">
								    <a class="nav-link" href="list-users.jsp">Manage Members</a>
								</li>
                                <li class="nav-items">
								    <a class="nav-link" href="list-genres.jsp">Manage Genres</a>
								</li>
                            </ul>
                        </div>
                    <% } %>

                    <%-- Content Manager Panel --%>
                    <% if ("moderator".equalsIgnoreCase(loggedUser.getRole())) { %>
                        <div class="section-box">
                            <h5>Content Manager Tools</h5>
                            <ul>
                                <li class="nav-items">
								    <a class="nav-link" href="add-movie.jsp">Add Contents</a>
								</li>
                                <li class="nav-items">
								    <a class="nav-link" href="list-review.jsp">Manage Reviews</a>
								</li>
                            </ul>
                        </div>
                    <% } %>

                    <%-- Viewer Panel --%>
                    <% if ("viewer".equalsIgnoreCase(loggedUser.getRole())) { %>
                        <div class="section-box">
                            <h5>Viewer Features</h5>
                            <ul>
                                <li class="nav-items">
								    <a class="nav-link" href="watchlist.jsp">Watchlist</a>
								</li>
                                <li class="nav-items">
								    <a class="nav-link" href="cards">Manage your cards</a>
								</li>
                            </ul>
                        </div>
                    <% } %>
                </div>

                <!-- Settings Tab -->
                <div class="tab-pane fade" id="v-pills-settings" role="tabpanel">
                    <h4>Account Settings</h4>
                    <p>Coming soon: update password, email, and preferences.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script src="JS/bootstrap.bundle.min.js"></script>
</body>
</html>
