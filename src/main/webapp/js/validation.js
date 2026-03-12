// Javascript Validation - Session 3 Output

document.addEventListener("DOMContentLoaded", function() {
    
    // Validate Registration Form
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', function(e) {
            let isValid = true;
            
            const name = document.getElementById('fullName').value.trim();
            const email = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value;
            
            if(name.length < 3) {
                showError('fullNameError', 'Name must be at least 3 characters.');
                isValid = false;
            } else { hideError('fullNameError'); }

            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if(!emailRegex.test(email)) {
                showError('emailError', 'Please enter a valid email address.');
                isValid = false;
            } else { hideError('emailError'); }

            if(password.length < 6) {
                showError('passwordError', 'Password must be at least 6 characters.');
                isValid = false;
            } else { hideError('passwordError'); }

            if (!isValid) e.preventDefault();
        });
    }

    // Validate Job Posting Form
    const jobForm = document.getElementById('jobForm');
    if (jobForm) {
        jobForm.addEventListener('submit', function(e) {
            let isValid = true;
            
            const title = document.getElementById('title').value.trim();
            const company = document.getElementById('company').value.trim();
            
            if(title === '') {
                showError('titleError', 'Job title is required.');
                isValid = false;
            } else { hideError('titleError'); }

            if(company === '') {
                showError('companyError', 'Company name is required.');
                isValid = false;
            } else { hideError('companyError'); }

            if (!isValid) e.preventDefault();
        });
    }
});

function showError(id, message) {
    const el = document.getElementById(id);
    if(el) {
        el.innerText = message;
        el.style.display = 'block';
    }
}

function hideError(id) {
    const el = document.getElementById(id);
    if(el) {
        el.style.display = 'none';
    }
}
