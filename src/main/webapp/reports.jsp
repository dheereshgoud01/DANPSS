<%@ page import="com.danpss.util.DatabaseConnection" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || (!"PLACEMENT_OFFICER".equals(role) && !"ADMIN".equals(role))) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Placement Reports - DANPSS</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="dashboard_po.jsp">← Back to Dashboard</a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 fw-semibold">Reports Hub</span>
            <a href="LogoutServlet" class="btn btn-sm btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h3 class="fw-bold mb-4" style="color: #0f2027;">Placement Analytics</h3>

    <!-- Filter Form -->
    <div class="card card-custom p-4 mb-4">
        <form method="GET" action="reports.jsp" class="row gx-3 gy-2 align-items-center">
            <div class="col-sm-4">
                <label class="visually-hidden">Company</label>
                <input type="text" class="form-control" name="companyFilter" placeholder="Filter by Company name...">
            </div>
            <div class="col-sm-3">
                <label class="visually-hidden">Min Package</label>
                <input type="number" step="0.5" class="form-control" name="minPackage" placeholder="Min Package (LPA)">
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary-custom text-white fw-semibold">Generate Report</button>
            </div>
            <div class="col-auto">
                <a href="reports.jsp" class="btn btn-outline-secondary fw-semibold">Reset</a>
            </div>
        </form>
    </div>

    <!-- Data Table -->
    <div class="card card-custom p-4">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-dark" style="background-color: #0f2027;">
                    <tr>
                        <th>Student Name</th>
                        <th>Roll Number</th>
                        <th>Company Placed</th>
                        <th>Job Role</th>
                        <th>Package (LPA)</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        Connection conn = null;
                        PreparedStatement ps = null;
                        ResultSet rs = null;

                        try {
                            conn = DatabaseConnection.getConnection();
                            
                            // Base Query with joins for Session 5 Reporting Analytics
                            String sql = "SELECT u.full_name, s.roll_number, p.company_placed, " +
                                         "p.job_role, p.package_lpa, p.placement_date " +
                                         "FROM placement_records p " +
                                         "JOIN student_profiles s ON p.student_id = s.student_id " +
                                         "JOIN users u ON s.student_id = u.user_id WHERE 1=1";
                            
                            String companyFilter = request.getParameter("companyFilter");
                            String minPackageStr = request.getParameter("minPackage");

                            if (companyFilter != null && !companyFilter.trim().isEmpty()) {
                                sql += " AND p.company_placed LIKE ?";
                            }
                            if (minPackageStr != null && !minPackageStr.trim().isEmpty()) {
                                sql += " AND p.package_lpa >= ?";
                            }
                            
                            sql += " ORDER BY p.package_lpa DESC";

                            ps = conn.prepareStatement(sql);
                            
                            int paramIndex = 1;
                            if (companyFilter != null && !companyFilter.trim().isEmpty()) {
                                ps.setString(paramIndex++, "%" + companyFilter + "%");
                            }
                            if (minPackageStr != null && !minPackageStr.trim().isEmpty()) {
                                ps.setDouble(paramIndex++, Double.parseDouble(minPackageStr));
                            }

                            rs = ps.executeQuery();
                            boolean hasData = false;
                            
                            while(rs.next()) {
                                hasData = true;
                    %>
                            <tr>
                                <td class="fw-semibold"><%= rs.getString("full_name") %></td>
                                <td><%= rs.getString("roll_number") %></td>
                                <td><span class="badge bg-secondary"><%= rs.getString("company_placed") %></span></td>
                                <td><%= rs.getString("job_role") %></td>
                                <td class="text-success fw-bold"><%= rs.getDouble("package_lpa") %> LPA</td>
                                <td><%= rs.getDate("placement_date") %></td>
                            </tr>
                    <%
                            }
                            if (!hasData) {
                    %>
                                <tr><td colspan="6" class="text-center text-muted py-4">No placement records found matching criteria.</td></tr>
                    <%      }
                        } catch(Exception e) {
                            out.println("<tr><td colspan='6' class='text-danger'>Error loading report: " + e.getMessage() + "</td></tr>");
                        } finally {
                            if(rs != null) rs.close();
                            if(ps != null) ps.close();
                            if(conn != null) conn.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
