<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Management</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css" rel="stylesheet">
    <style>
        /* Custom Button Styles */
        .btn-custom {
            margin: 5px;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }

        /* Button Group Styles */
        .btn-group {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-top: 20px;
        }

        /* Icon Styles */
        .btn i {
            margin-right: 5px;
        }

        /* Main Doctor Icon Styles */
        .main-icon {
            text-align: center;
            margin-top: 20px;
        }
        .main-icon i {
            font-size: 100px;
            color: #007bff;
        }

        /* Form Container Styles */
        .form-container {
            margin-top: 40px;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            max-width: 500px;
            margin: 40px auto;
        }
    </style>
</head>
<body>
    <!-- Main Doctor Icon -->
    <div class="main-icon">
        <i class="fas fa-user-md"></i>
    </div>

    <!-- Button Bar -->
    <div class="container">
        <div class="btn-group">
            <a href="add-doctor" class="btn btn-primary btn-custom">
                <i class="fas fa-user-plus"></i> Add Doctor
            </a>
            <a href="select_doctor" class="btn btn-success btn-custom">
                <i class="fas fa-search"></i> Select by Doctor ID
            </a>
            <a href="select_all" class="btn btn-info btn-custom">
                <i class="fas fa-users"></i> All Doctors
            </a>
            <a href="select_all" class="btn btn-warning btn-custom">
                <i class="fas fa-edit"></i> Update/Remove Doctor
            </a>
        </div>
    </div>

    <!-- Search Form -->
    <div class="container">
        <div class="form-container">
            <h2 class="text-center">Search doctorRecord</h2>
            <form action="select" method="get">
                <div class="form-group">
                    <label for="id">Enter Doctor ID:</label>
                    <input type="text" id="id" name="id" class="form-control">
                </div>
                <button type="submit" class="btn btn-primary btn-block">Search</button>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
