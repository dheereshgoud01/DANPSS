<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"STUDENT".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_student.jsp">DANPSS Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 fw-semibold">Hello, <%= session.getAttribute("fullName") %></span>
            <a href="LogoutServlet" class="btn btn-sm btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<!-- Hero Section for Student -->
<div class="hero-section mb-5 text-center">
    <div class="container">
        <h1 class="fw-bold mb-3">Your Career Hub</h1>
        <p class="lead" style="opacity: 0.9;">Discover jobs, get mentorship, and connect with alumni.</p>
    </div>
</div>

<div class="container">
    <div class="row">
        <!-- Dashboard Navigation Matrix -->
        <div class="col-md-4 mb-4">
            <div class="card card-custom p-4 text-center h-100">
                <h4 class="fw-bold">My Applications</h4>
                <p class="text-muted small">Track your job applications and statuses.</p>
                <a href="my_applications.jsp" class="btn btn-outline-dark mt-auto">View Tracker</a>
            </div>
        </div>
        
        <!-- Session 6: Recommendation Engine Hook -->
        <div class="col-md-8 mb-4">
            <div class="card card-custom p-4 h-100" style="border-left: 5px solid #2c5364;">
                <h4 class="fw-bold mb-3">AI Recommendations</h4>
                <p class="text-muted">Based on your skills and batch year, we recommend the following opportunities and mentors.</p>
                
                <div class="mt-3">
                    <a href="RecommendationServlet" class="btn btn-primary-custom text-white py-2 px-4 shadow-sm">
                        Generate My Matches &nbsp; ⚡
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
