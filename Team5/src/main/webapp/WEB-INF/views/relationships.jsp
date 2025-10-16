<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.pft.model.UserRelationship" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="com.pft.model.User" %>

<!DOCTYPE html>
<html>
<head>
    <title>Relationships</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .content-area {
            margin-left: 260px;
            padding: 30px;
        }
        .card {
            margin-bottom: 20px;
        }
        .form-inline .form-control {
            width: auto;
            margin-right: 10px;
        }
        .form-inline .btn {
            margin-top: 10px;
        }
        @media screen and (max-width: 768px) {
            .content-area {
                margin-left: 0;
                padding: 15px;
            }
        }
    </style>
    <script>
        function validateForm() {
            const userId = document.getElementById("relatedUserId").value;
            const type = document.getElementById("relationshipType").value;
            if (!userId || isNaN(userId) || userId <= 0 || !Number.isInteger(Number(userId))) {
                alert("Please enter a valid User ID (positive integer).");
                return false;
            }
            if (!type.trim()) {
                alert("Please enter a relationship type.");
                return false;
            }
            return true;
        }

        function confirmAction(message) {
            return confirm(message);
        }
    </script>
</head>
<body>

<jsp:include page="sidebar.jsp" />

<div class="content-area">
    <h2><i class="fas fa-users"></i> Manage Relationships</h2>

    <!-- Message Alerts -->
    <%
        String errorMessage = (String) request.getAttribute("errorMessage");
        String successMessage = (String) request.getAttribute("successMessage");
        if (errorMessage != null) {
    %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <%= errorMessage %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } else if (successMessage != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <%= successMessage %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <!-- Add Relationship Form -->
    <div class="card shadow-sm">
        <div class="card-body">
            <h5 class="card-title">Send Relationship Request</h5>
            <form method="post" action="<%= request.getContextPath() %>/relationships/send" class="form-inline" onsubmit="return validateForm();">
                <input type="number" id="relatedUserId" name="relatedUserId" placeholder="User ID" class="form-control" min="1" required />
                <input type="text" id="relationshipType" name="relationshipType" placeholder="e.g., Sister, Brother" class="form-control" required />
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-paper-plane"></i> Send
                </button>
            </form>
        </div>
    </div>

    <!-- Accepted Relationships -->
<h4 class="mt-4">Connected Users</h4>
<div class="row">
<%
    List<UserRelationship> acceptedRelationships = (List<UserRelationship>) request.getAttribute("acceptedRelationships");
    if (acceptedRelationships != null && !acceptedRelationships.isEmpty()) {
        for (UserRelationship rel : acceptedRelationships) {
%>
    <div class="col-md-6">
        <div class="card shadow-sm sm-3">
            <div class="card-body">
                <h5 class="card-title">
                    <i class="fas fa-user-check text-success"></i> User ID: <%= rel.getRelatedUserId() %>
                </h5>
                <form method="post" action="<%= request.getContextPath() %>/relationships/edit" class="d-flex align-items-center gap-2 mb-2">
                    <input type="hidden" name="id" value="<%= rel.getId() %>" />
                    <input type="text" name="relationshipType" value="<%= rel.getRelationshipType() %>" class="form-control form-control-sm" />
                    <button type="submit" class="btn btn-success btn-sm">
                        <i class="fas fa-edit"></i> 
                    </button>
                </form>
                <form method="post" action="<%= request.getContextPath() %>/relationships/reject" onsubmit="return confirmAction('Are you sure you want to remove this relationship?');">
                    <input type="hidden" name="id" value="<%= rel.getId() %>" />
                    <button type="submit" class="btn btn-outline-danger btn-sm">
                        <i class="fas fa-trash-alt"></i> 
                    </button>
                </form>
            </div>
        </div>
    </div>
<%
        }
    } else {
%>
    <div class="col-12">
        <p>No accepted relationships yet.</p>
    </div>
<% } %>
</div>

   <!-- Pending Requests -->
<h4 class="mt-4">Pending Requests You Received</h4>
<div class="row">
<%
    List<UserRelationship> pendingRequests = (List<UserRelationship>) request.getAttribute("pendingRequests");
    if (pendingRequests != null && !pendingRequests.isEmpty()) {
        for (UserRelationship rel : pendingRequests) {
%>
    <div class="col-md-6">
        <div class="card shadow-sm mb-3">
            <div class="card-body">
                <h5 class="card-title"><i class="fas fa-user-plus text-primary"></i> Request from User ID: <%= rel.getUserId() %></h5>
                <p class="card-text">Relationship Type: <strong><%= rel.getRelationshipType() %></strong></p>
                <div class="d-flex gap-2">
                    <form method="post" action="<%= request.getContextPath() %>/relationships/accept" class="me-2">
                        <input type="hidden" name="id" value="<%= rel.getId() %>" />
                        <button type="submit" class="btn btn-success btn-sm">
                            <i class="fas fa-check"></i> Accept
                        </button>
                    </form>
                    <form method="post" action="<%= request.getContextPath() %>/relationships/reject" onsubmit="return confirmAction('Reject this request?');">
                        <input type="hidden" name="id" value="<%= rel.getId() %>" />
                        <button type="submit" class="btn btn-outline-danger btn-sm">
                            <i class="fas fa-times"></i> Reject
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
<%
        }
    } else {
%>
    <div class="col-12">
        <p>No new requests.</p>
    </div>
<% } %>
</div>

<!-- Bootstrap JS for dismissible alerts -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.min.js"></script>
</body>
</html>
