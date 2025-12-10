<%@ page import="java.util.List" %>
<%@ page import="model.User" %>
<%@ page import="service.UserService" %>
<%@ include file="header.jsp" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }

    List<User> userList = new UserService().getAllUsers();
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Management | FilmLane</title>
    <style>
    
    	a.back-link {
            color: #f5c518;
            text-decoration: none;
            font-weight: 500;
        }

        a.back-link:hover {
            text-decoration: underline;
        }
        
    </style>
</head>
<body style="background-color: #121619; color: white;">

<div class="container mt-5 mb-5 p-4 bg-dark rounded shadow-lg">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-warning">Member Management</h2>
        <a href="add-user.jsp" class="btn btn-warning text-dark fw-semibold">+ Add New Member</a>
    </div>

    <div class="table-responsive">
        <table class="table table-dark table-hover table-bordered align-middle text-white">
            <thead class="table-dark text-center">
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Username</th>
                    <th scope="col">Email</th>
                    <th scope="col">Full Name</th>
                    <th scope="col">Role</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody>
            <% for (User u : userList) {
                String role = u.getRole();
                if (!("admin".equalsIgnoreCase(role) || "moderator".equalsIgnoreCase(role))) continue;
            %>
                <tr>
                    <td><%= u.getUserId() %></td>
                    <td><%= u.getUsername() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getFullName() %></td>
                    <td>
                        <span class="badge bg-<%= "admin".equalsIgnoreCase(role) ? "danger" : "info" %> text-uppercase">
                            <%= role %>
                        </span>
                    </td>
                    <td>
                        <div class="d-flex justify-content-between align-items-center">
                            <a href="edit-user.jsp?id=<%= u.getUserId() %>" class="btn btn-sm btn-outline-light">Edit</a>
                            <% if (loggedUser.getUserId() != u.getUserId()) { %>
                                <a href="delete-user?id=<%= u.getUserId() %>" class="btn btn-sm btn-outline-danger"
                                   onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
                            <% } else { %>
                                <span class="text-secondary small fst-italic mt-2">You</span>
                            <% } %>
                        </div>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <a href="javascript:history.back()" class="back-link" style="color:#f5c518;">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
