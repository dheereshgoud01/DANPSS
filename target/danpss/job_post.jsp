<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DANPSS - Post Job/Internship</title>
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
        <a class="navbar-brand" href="dashboard_alumni.jsp">DANPSS Dashboard</a>
        <div class="d-flex">
            <span class="navbar-text me-3">Welcome, Alumni</span>
            <a href="LogoutServlet" class="btn btn-sm btn-outline-danger">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card card-custom p-5">
                <h3 class="mb-4" style="color: #0f2027; font-weight: 700;">Post an Opportunity</h3>
                <p class="text-muted mb-4">Share job or internship opportunities with the student network.</p>

                <form id="jobForm" action="JobPostServlet" method="POST">
                    
                    <div class="row mb-3">
                        <div class="col-md-8">
                            <label class="form-label fw-semibold">Job Title</label>
                            <input type="text" class="form-control" id="title" name="title" required>
                            <div id="titleError" class="error-msg"></div>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold">Type</label>
                            <select class="form-select" name="jobType" required>
                                <option value="JOB">Full-Time Job</option>
                                <option value="INTERNSHIP">Internship</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Company Name</label>
                            <input type="text" class="form-control" id="company" name="company" required>
                            <div id="companyError" class="error-msg"></div>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Location</label>
                            <input type="text" class="form-control" name="location" placeholder="e.g. Remote, Bangalore">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Description / Role Requirements</label>
                        <textarea class="form-control" name="description" rows="5" required></textarea>
                    </div>

                    <div class="row mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Required Skills (Comma separated)</label>
                            <input type="text" class="form-control" name="requiredSkills" placeholder="Java, SQL, Spring Boot">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-semibold">Eligibility Criteria</label>
                            <input type="text" class="form-control" name="eligibilityCriteria" placeholder="B.Tech CSE, 8+ CGPA">
                        </div>
                    </div>

                    <div class="d-grid mt-4">
                        <button type="submit" class="btn btn-primary-custom text-white py-2" style="font-weight: 600;">Post Opportunity</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="js/validation.js"></script>
</body>
</html>
