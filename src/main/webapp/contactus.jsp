<%@ page import="model.User" %>
<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Contact Us | FilmLane</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }

        .contact-container {
            max-width: 700px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.4);
        }

        .contact-container h1 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .form-label {
            font-weight: 500;
        }

        .form-control,
        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.05);
            color: #fff;
            border: 1px solid #444;
            box-shadow: none;
        }

        .form-control:focus {
            border-color: #f5c518;
        }

        .btn-send {
            background-color: #f5c518;
            color: #000;
            font-weight: bold;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
        }

        .btn-send:hover {
            background-color: #d4af0c;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="contact-container">
    <h1>Contact Us</h1>

    <form action="#" method="post">
        <div class="mb-3">
            <label for="name" class="form-label">Your Name</label>
            <input type="text" id="name" name="name" class="form-control" required />
        </div>

        <div class="mb-3">
            <label for="email" class="form-label">Your Email</label>
            <input type="email" id="email" name="email" class="form-control" required />
        </div>

        <div class="mb-3">
            <label for="subject" class="form-label">Subject</label>
            <input type="text" id="subject" name="subject" class="form-control" required />
        </div>

        <div class="mb-3">
            <label for="message" class="form-label">Message</label>
            <textarea id="message" name="message" rows="5" class="form-control" required></textarea>
        </div>

        <button type="submit" class="btn btn-send w-100">Send Message</button>
    </form>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
