<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DANPSS - Complete Profile</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="#">DANPSS</a>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card card-custom p-5">
                <h3 class="mb-4 text-center">Complete Your Profile</h3>
                <p class="text-center text-muted mb-4">Please fill in additional details to unlock networking features.</p>

                <%-- Using implicit scriptlet logic assuming standard Session attributes --%>
                <% String sessionRole = (String) session.getAttribute("role"); 
                   if(sessionRole == null) sessionRole = "STUDENT"; // Default purely for UI example 
                %>

                <form action="ProfileServlet" method="POST">
                    
                    <% if("STUDENT".equals(sessionRole)) { %>
                    <!-- Student Specific Fields -->
                    <h5 class="mb-3 text-primary" style="color: #2c5364 !important;">Academic Details</h5>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Roll Number</label>
                            <input type="text" class="form-control" name="rollNumber" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Department</label>
                            <select class="form-select" name="department" required>
                                <option value="CSE">Computer Science</option>
                                <option value="ECE">Electronics</option>
                                <option value="MECH">Mechanical</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Batch Year</label>
                            <input type="number" class="form-control" name="batchYear" placeholder="2027" required>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">CGPA</label>
                            <input type="number" step="0.01" class="form-control" name="cgpa" placeholder="8.5">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Skills</label>
                            <input type="text" class="form-control" name="skills" placeholder="Java, Python, React">
                        </div>
                    </div>
                    <% } else if("ALUMNI".equals(sessionRole)) { %>
                    <!-- Alumni Specific Fields -->
                    <h5 class="mb-3 text-primary" style="color: #2c5364 !important;">Career Details</h5>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Graduation Year</label>
                            <input type="number" class="form-control" name="graduatedYear" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Current Company</label>
                            <input type="text" class="form-control" name="currentCompany" required>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Designation</label>
                            <input type="text" class="form-control" name="designation">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Industry</label>
                            <input type="text" class="form-control" name="industry" placeholder="IT, Finance, etc.">
                        </div>
                    </div>
                    <div class="mb-4 form-check">
                        <input type="checkbox" class="form-check-input" id="mentorship" name="mentorshipAvailable" value="true" checked>
                        <label class="form-check-label" for="mentorship">I am available to mentor current students</label>
                    </div>
                    <% } %>

                    <div class="text-end mt-4">
                        <button type="submit" class="btn btn-primary-custom text-white px-5 py-2">Save Profile</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
