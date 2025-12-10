<%@ page import="model.User" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add User | FilmLane</title>    
    <link rel="icon" href="img/favicon.svg" type="image/png">
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .form-wrapper {
            max-width: 500px;
            margin: 100px auto;
            background-color: rgba(18, 22, 25, 0.8);
            padding: 40px 30px;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(8px);
        }

        h2 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            color: #fff;
        }

        .form-control {
            background-color: rgba(0, 0, 0, 0.2);
            color: #fff;
            border: 1px solid #444;
        }

        .form-control:focus {
            background-color: rgba(0, 0, 0, 0.3);
            border-color: #f5c518;
            box-shadow: 0 0 0 0.2rem rgba(245, 197, 24, 0.25);
        }

        .btn-warning {
            font-weight: 600;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="container">
    <div class="form-wrapper">
        <h2 class="text-center text-warning mb-4">Add New Member</h2>
        <form action="add-user" method="post">
            <div class="mb-3">
                <label for="fullName" class="form-label">Full Name</label>
                <input type="text" name="fullName" id="fullName" class="form-control" required>
            </div>

            <div class="mb-3">
                <label for="username" class="form-label">Username</label>
                <input type="text" name="username" id="username" class="form-control" required>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email</label>
                <input type="email" name="email" id="email" class="form-control" required>
            </div>

            <div class="mb-3">
            	<label for="password" class="form-label">Password</label>
	            <input type="password" class="form-control" name="password" id="password" placeholder="Password" required>
	            <small id="passwordHelp" class="form-text text-warning mt-2" style="display: block;"></small>
	        </div>

            <div class="mb-4">
                <label for="role" class="form-label">Role</label>
                <select name="role" id="role" class="form-select" required>
                    <option value="moderator">Moderator</option>
                    <option value="admin">Admin</option>
                </select>
            </div>

            <button type="submit" class="btn btn-warning w-100">Add Member</button>
        </form>

        <a href="javascript:history.back()" class="back-link">&larr; Back</a>
    </div>
</div>

<script>
    const passwordField = document.getElementById('password');
    const passwordHelp = document.getElementById('passwordHelp');
    const form = document.querySelector("form");

    function validatePassword(password) {
        const length = /.{8,}/;
        const upper = /[A-Z]/;
        const lower = /[a-z]/;
        const number = /[0-9]/;
        const special = /[\W_]/;

        const tests = [
            { test: length, label: "8 characters" },
            { test: upper, label: "1 uppercase letter" },
            { test: lower, label: "1 lowercase letter" },
            { test: number, label: "1 number" },
            { test: special, label: "1 special character" },
        ];

        const failed = tests.filter(t => !t.test.test(password));
        return {
            isValid: failed.length === 0,
            message: failed.length
            ? "Password must contain:<br><ul style='padding-left: 18px; margin: 8px 0;'>" +
                failed.map(t => "<li>" + t.label + "</li>").join('') +
              "</ul>"
            : "<span style='color: #4CAF50;'>Looks good</span>"

        };
    }

    passwordField.addEventListener('input', () => {
        const result = validatePassword(passwordField.value);
        passwordHelp.innerHTML = result.message;
        passwordHelp.style.color = result.isValid ? "#4CAF50" : "#ffc107";
    });

    form.addEventListener('submit', function(e) {
        const result = validatePassword(passwordField.value);
        if (!result.isValid) {
            e.preventDefault();
            passwordHelp.innerHTML = result.message;
            passwordHelp.style.color = "#ff4c4c";
            alert("Your password does not meet the required conditions. Please fix the issues below.");
        }
    });
</script>

<%@ include file="footer.jsp" %>
</body>
</html>
