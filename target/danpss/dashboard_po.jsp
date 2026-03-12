<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"PLACEMENT_OFFICER".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>PO Dashboard - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_po.jsp">DANPSS Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 fw-semibold">Hello, <%= session.getAttribute("fullName") %> (Placement Officer)</span>
            <a href="LogoutServlet" class="btn btn-sm btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row">
        <!-- Quick Stats Placeholder -->
        <div class="col-md-4 mb-4">
            <div class="card card-custom p-4 text-center">
                <h5 class="text-muted">Total Students</h5>
                <h2 class="fw-bold" style="color: #2c5364;">450</h2>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card card-custom p-4 text-center">
                <h5 class="text-muted">Active Alumni</h5>
                <h2 class="fw-bold" style="color: #2c5364;">120</h2>
            </div>
        </div>
        <div class="col-md-4 mb-4">
            <div class="card card-custom p-4 text-center">
                <h5 class="text-muted">Jobs/Internships</h5>
                <h2 class="fw-bold" style="color: #2c5364;">35</h2>
            </div>
        </div>
    </div>

    <!-- Actions -->
    <div class="row mt-4">
        <div class="col-md-6 mb-4">
            <div class="card card-custom p-4 h-100">
                <h4 class="fw-bold mb-3">Placement Reports</h4>
                <p class="text-muted">Generate and filter analytics on student placements.</p>
                <a href="reports.jsp" class="btn btn-primary-custom text-white mt-auto py-2">View Analytics Hub</a>
            </div>
        </div>
        <div class="col-md-6 mb-4">
            <div class="card card-custom p-4 h-100">
                <h4 class="fw-bold mb-3">Post Opportunity</h4>
                <p class="text-muted">Publish new job drives directly to the student portal.</p>
                <a href="job_post.jsp" class="btn btn-outline-dark mt-auto py-2">Add New Post</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
