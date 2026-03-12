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

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String role = (String) session.getAttribute("role");

        try (Connection conn = DatabaseConnection.getConnection()) {
            if ("STUDENT".equals(role)) {
                String sql = "INSERT INTO student_profiles (student_id, roll_number, department, batch_year, cgpa, skills) VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.setString(2, request.getParameter("rollNumber"));
                    ps.setString(3, request.getParameter("department"));
                    ps.setInt(4, Integer.parseInt(request.getParameter("batchYear")));
                    
                    String cgpaStr = request.getParameter("cgpa");
                    if (cgpaStr != null && !cgpaStr.isEmpty()) {
                        ps.setDouble(5, Double.parseDouble(cgpaStr));
                    } else {
                        ps.setNull(5, java.sql.Types.DECIMAL);
                    }
                    
                    ps.setString(6, request.getParameter("skills"));
                    ps.executeUpdate();
                }
                response.sendRedirect("dashboard_student.jsp");

            } else if ("ALUMNI".equals(role)) {
                String sql = "INSERT INTO alumni_profiles (alumni_id, graduated_year, current_company, designation, industry, mentorship_available) VALUES (?, ?, ?, ?, ?, ?)";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setInt(1, userId);
                    ps.setInt(2, Integer.parseInt(request.getParameter("graduatedYear")));
                    ps.setString(3, request.getParameter("currentCompany"));
                    ps.setString(4, request.getParameter("designation"));
                    ps.setString(5, request.getParameter("industry"));
                    
                    boolean mentorship = request.getParameter("mentorshipAvailable") != null;
                    ps.setBoolean(6, mentorship);
                    
                    ps.executeUpdate();
                }
                response.sendRedirect("dashboard_alumni.jsp");

            } else {
                response.sendRedirect("index.jsp"); // Fallback for PO (no profile needed)
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Typically pass errors mapping, simplified here
            response.sendRedirect("profile_form.jsp?error=exception");
        }
    }
}
