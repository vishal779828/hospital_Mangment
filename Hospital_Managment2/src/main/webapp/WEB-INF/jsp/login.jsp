<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login and Sign Up Form</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-image: url('./resource/images/doctor.jpg');
            background-size: cover;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .auth-container {
            border: 2px solid black;
            max-width: 500px;
            width: 100%;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 123, 255, 0.5);
            background-color: rgba(255, 255, 255, 0.8); /* Add transparency */
        }
        .icon-color {
            color: #007bff;
        }
        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
            font-size: 1.5rem;
            padding: 1rem 1.5rem;
        }
        .btn-primary:hover {
            background-color: #0056b3;
            border-color: #0056b3;
        }
        .input-group-text {
            background-color: #e9ecef;
        }
        .form-control {
            font-size: 1.25rem;
            padding: 1rem 2.rem;
        }
        .form-control:focus {
            box-shadow: 0 0 10px rgba(0, 123, 255, 0.5);
            border-color: #007bff;
        }
        .input-group-prepend {
            flex: 0 0 auto;
        }
        select.form-control {
            padding-right: 1.75rem;
        }
        .error-message {
            color: red;
            font-size: 1.25rem;
            display: none;
        }
    </style>
</head>
<body>

<div class="auth-container bg-light">
    <ul class="nav nav-tabs" id="authTab" role="tablist">
        <li class="nav-item">
            <a class="nav-link active" id="login-tab" data-toggle="tab" href="#login" role="tab" aria-controls="login" aria-selected="true">Login</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" id="signup-tab" data-toggle="tab" href="#signup" role="tab" aria-controls="signup" aria-selected="false">Sign Up</a>
        </li>
    </ul>
    <div class="tab-content" id="authTabContent">
        <div class="tab-pane fade show active" id="login" role="tabpanel" aria-labelledby="login-tab">
            <h2 class="text-center" style="font-size: 40px;">Login</h2>
            <h3 id="errorMsg" class="error-message">${errorMsg}</h3>
            <form id="login-form" action="login-user" method="POST">
                <div class="form-group">
                    <label for="username"><b>Username</b></label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="fas fa-user icon-color"></i></span>
                        </div>
                        <input type="text" class="form-control" id="username" name="username" placeholder="Enter username" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="password"><b>Password</b></label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="fas fa-lock icon-color"></i></span>
                        </div>
                        <input type="password" class="form-control" id="password" name="password" placeholder="Enter password" required>
                    </div>
                </div>
                <div class="form-group">
                    <label for="role"><b>Role</b></label>
                    <div class="input-group">
                        <div class="input-group-prepend">
                            <span class="input-group-text"><i class="fas fa-user-tag icon-color"></i></span>
                        </div>
                        <select class="form-control" id="role" name="role" required>
                            <option value="doctor">Doctor</option>
                            <option value="hr">HR</option>
                        </select>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary btn-block">Login</button>
            </form>
        
               
           
        </div>
    </div>


<!-- Bootstrap and jQuery scripts -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
<script>
    // Check if there is an error message to display
    var errorMsg = "${errorMsg}"; // Replace with actual error message from the server
    if (errorMsg) {
        var errorElement = document.getElementById('errorMsg');
        errorElement.textContent = errorMsg;
        errorElement.style.display = 'block';

        // Hide the error message after 5 seconds
        setTimeout(function() {
            errorElement.style.display = 'none';
        }, 5000);
    }
</script>
</body>
</html>
