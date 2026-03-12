package com.danpss.servlet;

import com.danpss.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/JobPostServlet")
public class JobPostServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int postedBy = (int) session.getAttribute("userId");
        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String jobType = request.getParameter("jobType");
        String description = request.getParameter("description");
        String location = request.getParameter("location");
        String requiredSkills = request.getParameter("requiredSkills");
        String eligibilityCriteria = request.getParameter("eligibilityCriteria");

        try (Connection conn = DatabaseConnection.getConnection()) {
            String sql = "INSERT INTO jobs (posted_by, title, company, job_type, description, required_skills, eligibility_criteria, location) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, postedBy);
                ps.setString(2, title);
                ps.setString(3, company);
                ps.setString(4, jobType);
                ps.setString(5, description);
                ps.setString(6, requiredSkills);
                ps.setString(7, eligibilityCriteria);
                ps.setString(8, location);

                ps.executeUpdate();
                
                String role = (String) session.getAttribute("role");
                if ("ALUMNI".equals(role)) {
                    response.sendRedirect("dashboard_alumni.jsp?msg=job_posted");
                } else {
                    response.sendRedirect("dashboard_po.jsp?msg=job_posted");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("job_post.jsp?error=exception");
        }
    }
}
