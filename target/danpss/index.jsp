<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DANPSS - Login</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light fixed-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">DANPSS</a>
        <div class="d-flex">
            <a href="register.jsp" class="btn btn-outline-dark">Register</a>
        </div>
    </div>
</nav>

<!-- Hero Login Section -->
<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh; padding-top: 80px;">
    <div class="col-md-5">
        <div class="card card-custom p-4">
            <h3 class="text-center mb-4" style="color: #0f2027; font-weight: 700;">Welcome to DANPSS</h3>
            <p class="text-center text-muted mb-4">Digital Alumni Networking & Placement Support</p>
            
            <%-- Simple error handling display --%>
            <% if(request.getParameter("error") != null) { %>
                <div class="alert alert-danger" role="alert">
                    Invalid Credentials. Please try again.
                </div>
            <% } %>

            <form action="LoginServlet" method="POST">
                <div class="mb-3">
                    <label for="email" class="form-label">Email address</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                </div>
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                </div>
                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary-custom text-white py-2" style="font-weight: 600;">Login</button>
                </div>
                <div class="text-center mt-3">
                    <a href="register.jsp" class="text-decoration-none" style="color: #2c5364;">Don't have an account? Register here.</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
