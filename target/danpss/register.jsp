<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DANPSS - Register</title>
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
            <a href="index.jsp" class="btn btn-outline-dark">Login</a>
        </div>
    </div>
</nav>

<div class="container d-flex justify-content-center align-items-center" style="min-height: 100vh; padding-top: 80px;">
    <div class="col-md-6">
        <div class="card card-custom p-4">
            <h3 class="text-center mb-4" style="color: #0f2027; font-weight: 700;">Create an Account</h3>
            
            <form id="registerForm" action="RegisterServlet" method="POST">
                <div class="mb-3">
                    <label for="fullName" class="form-label">Full Name</label>
                    <input type="text" class="form-control" id="fullName" name="fullName" required>
                    <div id="fullNameError" class="error-msg"></div>
                </div>
                
                <div class="mb-3">
                    <label for="email" class="form-label">Email Address</label>
                    <input type="email" class="form-control" id="email" name="email" required>
                    <div id="emailError" class="error-msg"></div>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" required>
                    <div id="passwordError" class="error-msg"></div>
                </div>
                
                <div class="mb-4">
                    <label for="role" class="form-label">Select Your Role</label>
                    <select class="form-select" id="role" name="role" required>
                        <option value="" disabled selected>Select Role...</option>
                        <option value="STUDENT">Student</option>
                        <option value="ALUMNI">Alumni</option>
                        <option value="PLACEMENT_OFFICER">Placement Officer</option>
                    </select>
                </div>

                <div class="d-grid mt-4">
                    <button type="submit" class="btn btn-primary-custom text-white py-2" style="font-weight: 600;">Register Now</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="js/validation.js"></script>
</body>
</html>
