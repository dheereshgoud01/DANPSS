<%@ page import="java.util.List" %>
<%@ page import="com.danpss.servlet.RecommendationServlet.JobRecommendation" %>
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
    <title>AI Recommendations - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_student.jsp">← Back to Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text fw-semibold">Recommendation Engine</span>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="text-center mb-5">
        <h2 class="fw-bold" style="color: #0f2027;">Your AI Matches</h2>
        <p class="text-muted">Based on the skills on your profile, here are the top opportunities.</p>
    </div>

    <div class="row">
        <%
            List<JobRecommendation> jobs = (List<JobRecommendation>) request.getAttribute("recommendedJobs");
            if(jobs != null && !jobs.isEmpty()) {
                for(JobRecommendation job : jobs) {
        %>
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-custom p-4 h-100 position-relative">
                    <span class="badge bg-success position-absolute top-0 end-0 m-3">98% Match</span>
                    <h5 class="fw-bold text-primary" style="color: #2c5364 !important;"><%= job.getTitle() %></h5>
                    <h6 class="text-muted"><%= job.getCompany() %></h6>
                    <hr>
                    <p class="small mb-1"><strong>Type:</strong> <%= job.getType() %></p>
                    <p class="small text-muted border p-2 rounded bg-light" style="font-size: 0.85em;">
                        <strong>Skills Match:</strong> <%= job.getSkills() != null ? job.getSkills() : "Open to All" %>
                    </p>
                    <form action="ApplyJobServlet" method="POST" class="mt-auto">
                        <input type="hidden" name="jobId" value="<%= job.getJobId() %>">
                        <button type="submit" class="btn btn-outline-dark w-100">Apply Now</button>
                    </form>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <div class="col-12 text-center">
                <div class="card card-custom p-5">
                    <h4 class="text-muted">Not enough data to recommend.</h4>
                    <p>Please update your profile with more specific comma-separated skills (like "Java, Python, SQL") to generate matches.</p>
                </div>
            </div>
        <%
            }
        %>
    </div>
</div>

</body>
</html>
