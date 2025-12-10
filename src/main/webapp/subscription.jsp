<%@ page import="model.User, model.Subscription, service.SubscriptionService" %>
<%@ page import="service.CardService, java.util.List, model.Card" %>
<%@ page session="true" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    SubscriptionService service = new SubscriptionService();
    Subscription sub = service.getActiveSubscription(user.getUserId());
%>

<%
    CardService cardService = new CardService();
    List<Card> cards = cardService.getCardsByUserId(user.getUserId());
    boolean userHasCard = (cards != null && !cards.isEmpty());
%>

<!DOCTYPE html>
<html>
<head>
    <title>Subscription | FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .subscription-container {
            max-width: 600px;
            margin: 20px auto;
            padding: 40px;
            background-color: #181a1f;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        .subscription-container h2 {
            color: #f5c518;
            margin-bottom: 30px;
            text-align: center;
        }

        .form-control,
        .form-select {
            background-color: #2c2c2c;
            border: 1px solid #444;
            color: #fff;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-subscribe {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            transition: background-color 0.3s ease;
            display: block;
        }

        .btn-subscribe:hover {
            background-color: #d4af0c;
        }

        .btn-cancel {
            background-color: transparent;
            border: 2px solid #ff4c4c;
            color: #ff4c4c;
            font-weight: 600;
        }

        .btn-cancel:hover {
            background-color: #ff4c4c;
            color: #000;
        }

        .info-label {
            font-weight: 600;
        }

        a.back-link {
            color: #f5c518;
            display: block;
            text-align: center;
            margin-top: 20px;
        }

        a.back-link:hover {
            text-decoration: underline;
        }
        
        .card:hover {
		    transform: scale(1.05);
		    transition: transform 0.3s ease;
		    z-index: 2;
		}
		
		.card {
		    transition: transform 0.3s ease;
		}
		
		.access-denied {
            padding: 20px;
            background-color: rgba(255, 60, 60, 0.1);
            border: 1px solid #ff4c4c;
            color: #ff4c4c;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        
        .btn-upgrade {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
        }
		        
    </style>
</head>
<body>

<!-- Plan Comparison Section -->
<div class="container-fluid py-5">
  <div class="container">
    <div class="row justify-content-center text-white">

      <!-- Basic Plan -->
      <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-lg 
            <%= (sub != null && sub.getPlanName().equals("Basic")) 
                  ? "border-warning bg-dark bg-opacity-75" 
                  : "border border-secondary bg-dark" %>">
          <div class="card-body text-center">
            <h5 class="text-warning">Basic</h5>
            <h2 class="text-warning">$9.99</h2>
            <p class="text-secondary">Per Month</p>
            <ul class="list-unstyled text-start px-4 mt-3 mb-4 small text-light">
              <li>1 Device</li>
              <li>Standard Definition</li>
              <li>HD & Ultra HD</li>
              <li>Multi-device Access</li>
              <li>Premium Content</li>
            </ul>
            <p class="text-secondary"><%= (sub != null && sub.getPlanName().equals("Basic")) 
                  ? "Your Current Plan"
                  : "" %>
            </p>
          </div>
        </div>
      </div>

      <!-- Standard Plan -->
      <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-lg 
            <%= (sub != null && sub.getPlanName().equals("Standard")) 
                  ? "border-warning bg-dark bg-opacity-75" 
                  : "border border-secondary bg-dark" %>">
          <div class="card-body text-center">
            <h5 class="text-warning">Standard</h5>
            <h2 class="text-warning">$14.99</h2>
            <p class="text-secondary">Per Month</p>
            <ul class="list-unstyled text-start px-4 mt-3 mb-4 small text-light">
              <li>2 Devices</li>
              <li>HD Quality</li>
              <li>Ultra HD</li>
              <li>Multi-device Access</li>
              <li>Premium Content</li>
            </ul>
            <p class="text-secondary"><%= (sub != null && sub.getPlanName().equals("Standard")) 
                  ? "Your Current Plan"
                  : "" %>
            </p>
          </div>
        </div>
      </div>

      <!-- Premium Plan -->
      <div class="col-md-4 mb-4">
        <div class="card h-100 shadow-lg 
            <%= (sub != null && sub.getPlanName().equals("Premium")) 
                  ? "border-warning bg-dark bg-opacity-75" 
                  : "border border-secondary bg-dark" %>">
          <div class="card-body text-center">
            <h5 class="text-warning">Premium</h5>
            <h2 class="text-warning">$19.99</h2>
            <p class="text-secondary">Per Month</p>
            <ul class="list-unstyled text-start px-4 mt-3 mb-4 small text-light">
              <li>4 Devices</li>
              <li>Ultra HD</li>
              <li>Multi-device Access</li>
              <li>Premium Content</li>
              <li>Offline Viewing</li>
            </ul>
            <p class="text-secondary"><%= (sub != null && sub.getPlanName().equals("Premium")) 
                  ? "Your Current Plan"
                  : "" %>
            </p>
          </div>
        </div>
      </div>

    </div>
  </div>
</div>


<!-- Subscription Details -->
<div class="subscription-container">

    <h2>My Subscription</h2>

    <% if (sub != null) { %>
        <p><span class="info-label">Plan:</span> <%= sub.getPlanName() %></p>
        <p><span class="info-label">Price:</span> $<%= sub.getPrice() %></p>
        <p><span class="info-label">Start Date:</span> <%= sub.getStartDate() %></p>
        <p><span class="info-label">End Date:</span> <%= sub.getEndDate() %></p>
		
		<% if (userHasCard) { %>
	        <button type="button" class="btn btn-outline-warning w-100" data-bs-toggle="modal" data-bs-target="#editSubscriptionModal" style="margin-bottom: -15px; margin-top: 50px;">
	            Edit Subscription
	        </button>
		<% } %>

        <form action="cancel-subscription" method="post" class="mt-4">
            <button type="submit" class="btn btn-cancel w-100" onclick="return confirm('Are you sure you want to cancel subscrrption plan?');">Cancel Subscription</button>
        </form>
        
        <% if (!userHasCard) { %>        
        	<div class="access-denied">
			    <p>To update current subscription plan, please add a valid <strong>bank card</strong>.</p>
			    <a href="cards" class="btn-upgrade">Add a Bank Card</a>
		    </div>
        <% } %>

    <% } else { %>
        <p>You don't have an active subscription.</p>

		<% if (userHasCard) { %>
	        <form action="create-subscription" method="post" class="mt-4">
	            <div class="mb-3">
	                <label for="planName" class="form-label">Choose Plan:</label>
	                <select name="planName" class="form-select" required>
	                    <option value="Basic">Basic ($9.99)</option>
	                    <option value="Standard">Standard ($14.99)</option>
	                    <option value="Premium">Premium ($19.99)</option>
	                </select>
	            </div>
	
	            <div class="mb-3">
	                <label for="duration" class="form-label">Duration (days):</label>
	                <input type="number" name="duration" class="form-control" min="1" value="30" required>
	            </div>
	
	            <button type="submit" class="btn btn-subscribe w-100 mt-3">Subscribe</button>
	        </form>
		    <% } else { %>	        
	        	
	        	<div class="access-denied">
		            <p>To proceed with the subscription, please add a valid <strong>bank card</strong>.</p>
		            <a href="cards" class="btn-upgrade">Add a Bank Card</a>
		        </div>
	        	
	        <% } %>
    <% } %>

    <!-- Edit Modal -->
    <div class="modal fade" id="editSubscriptionModal" tabindex="-1" aria-labelledby="editSubscriptionModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <form action="update-subscription" method="post" class="modal-content bg-dark text-white border border-warning">
          <div class="modal-header">
            <h5 class="modal-title" id="editSubscriptionModalLabel">Edit Subscription</h5>
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">

            <input type="hidden" name="userId" value="<%= user.getUserId() %>">

            <div class="mb-3">
              <label class="form-label">Plan</label>
              <select class="form-select bg-dark text-white border-warning" name="planName" required>
                <option value="Basic" <%= sub != null && sub.getPlanName().equals("Basic") ? "selected" : "" %>>Basic ($9.99)</option>
                <option value="Standard" <%= sub != null && sub.getPlanName().equals("Standard") ? "selected" : "" %>>Standard ($14.99)</option>
                <option value="Premium" <%= sub != null && sub.getPlanName().equals("Premium") ? "selected" : "" %>>Premium ($19.99)</option>
              </select>
            </div>

            <div class="mb-3">
              <label class="form-label">Duration (days)</label>
              <input type="number" class="form-control bg-dark text-white border-warning" name="duration" min="1" value="30" required>
            </div>

          </div>
          <div class="modal-footer">
            <button type="submit" class="btn btn-warning text-dark">Update Subscription</button>
            <button type="button" class="btn btn-outline-light" data-bs-dismiss="modal">Cancel</button>
          </div>
        </form>
      </div>
    </div>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
