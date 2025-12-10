<%@ page import="java.util.List" %>
<%@ page import="model.Card, model.User" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }    
%>

<%
    List<Card> cards = (List<Card>) request.getAttribute("cards");
    boolean hasCard = (cards != null && !cards.isEmpty());
%>


<!DOCTYPE html>
<html>
<head>
    <title>Your Cards - FilmLane</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }

        .container1 {
            max-width: 800px;
            margin: 60px auto;
            padding: 30px;
            background-color: #181a1f;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
        }

        h2 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
        }

        .card-box {
            background-color: #1e1e1e;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 0 8px rgba(0,0,0,0.4);
        }

        .btn-edit, .btn-delete {
            font-size: 0.85rem;
            margin-right: 10px;
        }

        .btn-edit {
            color: #00bcd4;
        }

        .btn-edit:hover {
            text-decoration: underline;
        }

        .btn-delete {
            color: #ff4c4c;
        }

        .btn-delete:hover {
            text-decoration: underline;
        }

        .btn-add {
            background-color: #f5c518;
            color: #000;
            padding: 10px 20px;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
            border-radius: 6px;
            margin-bottom: 20px;
        }

        .btn-add:hover {
            background-color: #d4af0c;
        }

        .back-link {
            text-align: center;
            margin-top: 30px;
            display: block;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container1">
    <h2>Your Saved Cards</h2>

	<% if (!hasCard) { %>
    	<a href="cards?action=new" class="btn-add">+ Add New Card</a>
	<% } %>
	
    <% if (cards == null || cards.isEmpty()) { %>
        <p class="text-light">You have not added any cards yet.</p>
    <% } else {
        for (Card c : cards) {
            String masked = "Invalid";
            if (c.getCardNumber() != null && c.getCardNumber().length() >= 4) {
                masked = "**** **** **** " + c.getCardNumber().substring(c.getCardNumber().length() - 4);
            }
    %>
        <div class="card-box">
            <p><strong>Card Number:</strong> <%= masked %></p>
            <p><strong>Cardholder Name:</strong> <%= c.getCardholderName() %></p>
            <p><strong>Expiry Date:</strong> <%= c.getExpiryDate() %></p>

            <a href="cards?action=edit&id=<%= c.getId() %>" class="btn btn-sm btn-outline-light">Edit</a>
            <a href="cards?action=delete&id=<%= c.getId() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to delete this card?');">Delete</a>
        </div>
    <% } } %>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>

</body>
</html>
