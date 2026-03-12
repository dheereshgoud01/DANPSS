<%@ page import="com.danpss.util.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"STUDENT".equals(role)) {
        response.sendRedirect("index.jsp");
        return;
    }
    int studentId = (int) session.getAttribute("userId");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Applications - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_student.jsp">← Back to Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text fw-semibold">My Applications</span>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h3 class="fw-bold mb-4" style="color: #0f2027;">Application Tracker</h3>

    <% if("already_applied".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-warning">You have already applied for this position.</div>
    <% } else if("application_success".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">Application submitted successfully!</div>
    <% } %>

    <div class="card card-custom p-4">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th>Company</th>
                        <th>Job Title</th>
                        <th>Type</th>
                        <th>Applied On</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try (Connection conn = DatabaseConnection.getConnection()) {
                            String sql = "SELECT j.company, j.title, j.job_type, a.applied_on, a.status " +
                                         "FROM applications a " +
                                         "JOIN jobs j ON a.job_id = j.job_id " +
                                         "WHERE a.student_id = ? " +
                                         "ORDER BY a.applied_on DESC";
                            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                                ps.setInt(1, studentId);
                                ResultSet rs = ps.executeQuery();
                                boolean hasData = false;
                                
                                while(rs.next()) {
                                    hasData = true;
                                    String status = rs.getString("status");
                                    String badgeClass = "bg-secondary";
                                    if("ACCEPTED".equals(status)) badgeClass = "bg-success";
                                    else if("REJECTED".equals(status)) badgeClass = "bg-danger";
                                    else if("REVIEWED".equals(status) || "INTERVIEW_SCHEDULED".equals(status)) badgeClass = "bg-info text-dark";
                    %>
                                <tr>
                                    <td class="fw-semibold"><%= rs.getString("company") %></td>
                                    <td><%= rs.getString("title") %></td>
                                    <td><%= rs.getString("job_type") %></td>
                                    <td><%= rs.getTimestamp("applied_on") %></td>
                                    <td><span class="badge <%= badgeClass %>"><%= status %></span></td>
                                </tr>
                    <%
                                }
                                if(!hasData) {
                    %>
                                    <tr><td colspan="5" class="text-center text-muted py-4">You haven't applied to any opportunities yet.</td></tr>
                    <%
                                }
                            }
                        } catch(Exception e) {
                            out.println("<tr><td colspan='5' class='text-danger'>Error loading records.</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
        <div class="text-center mt-4">
             <a href="RecommendationServlet" class="btn btn-primary-custom text-white fw-bold">Find More Matches</a>
        </div>
    </div>
</div>

</body>
</html>
