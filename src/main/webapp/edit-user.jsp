<%@ page import="model.User" %>
<%@ page import="service.UserService" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }

    int userId = Integer.parseInt(request.getParameter("id"));
    UserService userService = new UserService();
    User userToEdit = userService.getUserById(userId);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit User | FilmLane</title>
    <link rel="icon" href="img/favicon.svg" type="image/png">
</head>
<body style="background-color: #121619; color: white;">

<%@ include file="header.jsp" %>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 bg-dark p-5 rounded shadow-lg">
            <h2 class="text-center text-warning mb-4">Edit User</h2>
            <form action="edit-user" method="post">
                <input type="hidden" name="userId" value="<%= userToEdit.getUserId() %>">

                <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="fullName" class="form-control bg-secondary text-white border-0" value="<%= userToEdit.getFullName() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" name="username" class="form-control bg-secondary text-white border-0" value="<%= userToEdit.getUsername() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <input type="email" name="email" class="form-control bg-secondary text-white border-0" value="<%= userToEdit.getEmail() %>" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Role</label>
                    <select name="role" class="form-select bg-secondary text-white border-0" required>
                        <option value="moderator" <%= "moderator".equalsIgnoreCase(userToEdit.getRole()) ? "selected" : "" %>>Moderator</option>
                        <option value="admin" <%= "admin".equalsIgnoreCase(userToEdit.getRole()) ? "selected" : "" %>>Admin</option>
                    </select>
                </div>

                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-warning text-dark fw-semibold">Update User</button>
                </div>
            </form>

            <div class="text-center mt-3">
                <a href="javascript:history.back()" class="text-warning text-decoration-none">&larr; Back</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
