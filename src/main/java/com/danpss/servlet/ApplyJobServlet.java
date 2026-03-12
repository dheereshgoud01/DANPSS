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
import java.sql.ResultSet;

@WebServlet("/ApplyJobServlet")
public class ApplyJobServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        if (!"STUDENT".equals(role)) {
            response.sendRedirect("index.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("userId");
        String jobIdStr = request.getParameter("jobId");
        
        if (jobIdStr == null || jobIdStr.trim().isEmpty()) {
            response.sendRedirect("RecommendationServlet");
            return;
        }

        int jobId = Integer.parseInt(jobIdStr);

        try (Connection conn = DatabaseConnection.getConnection()) {
            // Check if already applied
            String checkSql = "SELECT application_id FROM applications WHERE student_id = ? AND job_id = ?";
            try (PreparedStatement checkPs = conn.prepareStatement(checkSql)) {
                checkPs.setInt(1, studentId);
                checkPs.setInt(2, jobId);
                ResultSet rs = checkPs.executeQuery();
                if (rs.next()) {
                    response.sendRedirect("my_applications.jsp?msg=already_applied");
                    return;
                }
            }

            // Insert new application
            String insertSql = "INSERT INTO applications (student_id, job_id, status) VALUES (?, ?, 'PENDING')";
            try (PreparedStatement insertPs = conn.prepareStatement(insertSql)) {
                insertPs.setInt(1, studentId);
                insertPs.setInt(2, jobId);
                insertPs.executeUpdate();
            }
            
            response.sendRedirect("my_applications.jsp?msg=application_success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard_student.jsp?error=application_failed");
        }
    }
}
