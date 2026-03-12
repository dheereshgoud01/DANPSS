<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"ALUMNI".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Alumni Dashboard - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_alumni.jsp">DANPSS Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 fw-semibold">Hello, <%= session.getAttribute("fullName") %> (Alumni)</span>
            <a href="LogoutServlet" class="btn btn-sm btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <% if(request.getParameter("msg") != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            Activity completed successfully!
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <% } %>

    <div class="row">
        <!-- Mentorship Requests -->
        <div class="col-md-6 mb-4">
            <div class="card card-custom p-4 h-100">
                <h4 class="fw-bold mb-3">Mentorship Hub</h4>
                <p class="text-muted">View requests from students looking for guidance or resume reviews.</p>
                <button class="btn btn-outline-dark mt-auto py-2 disabled">View Requests (Coming Soon)</button>
            </div>
        </div>

        <!-- Post a Job -->
        <div class="col-md-6 mb-4">
            <div class="card card-custom p-4 h-100">
                <h4 class="fw-bold mb-3">Post Opportunity</h4>
                <p class="text-muted">Help your juniors by posting job/internship openings from your company.</p>
                <a href="job_post.jsp" class="btn btn-primary-custom text-white mt-auto py-2">Add New Post</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
