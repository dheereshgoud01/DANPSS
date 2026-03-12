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
import java.util.ArrayList;
import java.util.List;

@WebServlet("/RecommendationServlet")
public class RecommendationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("userId");
        String studentSkills = "";
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            // 1. Get Student Data for Rules
            String getStudentData = "SELECT skills, batch_year FROM student_profiles WHERE student_id=?";
            try(PreparedStatement ps = conn.prepareStatement(getStudentData)) {
                ps.setInt(1, studentId);
                ResultSet rs = ps.executeQuery();
                if(rs.next()) {
                    studentSkills = rs.getString("skills");
                    if (studentSkills == null) studentSkills = "";
                }
            }

            // 2. Rule Engine Implementation:
            // Match rule: Any of the student's skills appear in the Job's required skills.
            // (Using basic string matching for demonstration of Session 6 heuristic)
            String[] skillArray = studentSkills.split(",");
            List<String> conditions = new ArrayList<>();
            for(String s : skillArray) {
                if(!s.trim().isEmpty()) {
                    conditions.add("required_skills LIKE '%" + s.trim() + "%'");
                }
            }
            
            String whereClause = conditions.isEmpty() ? "1=1" : String.join(" OR ", conditions);
            
            String matchJobs = "SELECT job_id, title, company, job_type, location, required_skills " +
                               "FROM jobs WHERE is_active = TRUE AND (" + whereClause + ") " +
                               "ORDER BY job_id DESC LIMIT 10";
                               
            List<JobRecommendation> jobs = new ArrayList<>();
            try(PreparedStatement psJobs = conn.prepareStatement(matchJobs)) {
                ResultSet rsJobs = psJobs.executeQuery();
                while(rsJobs.next()) {
                    JobRecommendation j = new JobRecommendation();
                    j.jobId = rsJobs.getInt("job_id");
                    j.title = rsJobs.getString("title");
                    j.company = rsJobs.getString("company");
                    j.type = rsJobs.getString("job_type");
                    j.skills = rsJobs.getString("required_skills");
                    jobs.add(j);
                }
            }
            
            request.setAttribute("recommendedJobs", jobs);
            request.getRequestDispatcher("recommendations.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard_student.jsp?error=recommendation_engine_failed");
        }
    }
    
    // Inner DTO Class
    public static class JobRecommendation {
        public int jobId;
        public String title;
        public String company;
        public String type;
        public String skills;
        // Getters for JSP EL
        public int getJobId() { return jobId; }
        public String getTitle() { return title; }
        public String getCompany() { return company; }
        public String getType() { return type; }
        public String getSkills() { return skills; }
    }
}
