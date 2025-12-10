<%@ include file="header.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register | FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .register-container {
            max-width: 500px;
            margin: auto;
            padding: 60px 30px;
            margin-top: 100px;
            border-radius: 16px;
            background: rgba(24, 26, 31, 0.5);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.37);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.12);
        }

        .register-container h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #f5c518;
        }

        .form-control {
            background-color: rgba(0, 0, 0, 0.3);
            border: 1px solid #444;
            color: #fff;
        }

        .form-control:focus {
        	background-color: #fff;
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-register {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
        }

        .btn-register:hover {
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
    </style>
</head>
<body>

<div class="register-container">
    <h2>Create Your FilmLane Account</h2>

    <form action="register" method="post">
        <div class="mb-3">
            <input type="text" class="form-control" name="fullName" placeholder="Full Name" required>
        </div>

        <div class="mb-3">
            <input type="text" class="form-control" name="username" placeholder="Username" required>
        </div>

        <div class="mb-3">
            <input type="email" class="form-control" name="email" placeholder="Email Address" required>
        </div>

        <div class="mb-3">
            <input type="password" class="form-control" name="password" id="password" placeholder="Password" required>
            <small id="passwordHelp" class="form-text text-warning mt-2" style="display: block;"></small>
        </div>
        
        <div class="mb-3">
            <input type="password" class="form-control" name="confirm_password" id="confirm_password" placeholder="Confirm Password" required>
            <small id="confirm_passwordHelp" class="form-text text-warning mt-2" style="display: block;"></small>
        </div>

        <div class="d-grid">
            <button type="submit" class="btn btn-register">Register</button>
        </div>
    </form>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <p class="error-message"><%= request.getAttribute("errorMessage") %></p>
    <% } %>

    <div class="bottom-text">
        Already have an account? <a href="login.jsp">Login here</a>
    </div>
</div>

<%@ include file="footer.jsp" %>


<script>
    document.addEventListener("DOMContentLoaded", function () {
        const form = document.querySelector("form");
        const passwordField = document.getElementById("password");
        const confirmPasswordField = document.getElementById("confirm_password");
        const passwordHelp = document.getElementById("passwordHelp");
        const confirmPasswordHelp = document.getElementById("confirm_passwordHelp");

        function validatePassword(password) {
            const tests = [
                { test: /.{8,}/, label: "8 characters" },
                { test: /[A-Z]/, label: "1 uppercase letter" },
                { test: /[a-z]/, label: "1 lowercase letter" },
                { test: /[0-9]/, label: "1 number" },
                { test: /[\W_]/, label: "1 special character" },
            ];

            const failed = tests.filter(t => !t.test.test(password));
            return {
                isValid: failed.length === 0,
                message: failed.length
                    ? "Password must contain:<br><ul style='padding-left: 18px; margin: 8px 0;'>" +
                      failed.map(t => "<li>" + t.label + "</li>").join('') +
                      "</ul>"
                    : "<span style='color: #4CAF50;'>Looks good ✅</span>"
            };
        }

        function validatePasswordsMatch() {
            if (passwordField.value === "" || confirmPasswordField.value === "") {
                confirmPasswordHelp.textContent = "";
                return;
            }

            if (passwordField.value !== confirmPasswordField.value) {
                confirmPasswordHelp.textContent = "Passwords do not match.";
                return false;
            } else {
                confirmPasswordHelp.textContent = "";
                return true;
            }
        }

        passwordField.addEventListener('input', () => {
            const result = validatePassword(passwordField.value);
            passwordHelp.innerHTML = result.message;
            passwordHelp.style.color = result.isValid ? "#4CAF50" : "#ffc107";
            validatePasswordsMatch();
        });

        confirmPasswordField.addEventListener('input', validatePasswordsMatch);

        form.addEventListener('submit', function (e) {
            const passwordValidation = validatePassword(passwordField.value);
            const passwordsMatch = validatePasswordsMatch();

            if (!passwordValidation.isValid || !passwordsMatch) {
                e.preventDefault();
                passwordHelp.innerHTML = passwordValidation.message;
                passwordHelp.style.color = "#ff4c4c";

                if (!passwordsMatch) {
                    confirmPasswordHelp.textContent = "Passwords do not match.";
                }

                alert("Please fix the errors before submitting the form.");
            }
        });
    });
</script>



<%@ include file="footer.jsp" %>
</body>
</html>
