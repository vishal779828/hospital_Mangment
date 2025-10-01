<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Doctor Information</title>
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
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

        .container {
            max-width: 800px;
            padding: 20px;
            background-color: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #17a2b8;
        }

        .form-group label {
            font-weight: bold;
        }

        .form-control {
            border-radius: 10px;
            border: 2px solid #17a2b8;
        }

        .btn-primary {
            border-radius: 10px;
            background-color: #17a2b8;
            border: none;
        }

        .btn-primary:hover {
            background-color: #138496;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="text-center mb-4">Update Doctor Information</h2>
        <form action="updatedata" method="post">
            <input type="hidden" id="id" name="id" value="<%= request.getParameter("id") %>">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="name" class="required">Name</label>
                    <input type="text" class="form-control" id="name" name="name" value="<%= request.getParameter("name") %>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="contact" class="required">Contact</label>
                    <input type="text" class="form-control" id="contact" name="contact" value="<%= request.getParameter("contact") %>" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="experience" class="required">Experience</label>
                    <input type="text" class="form-control" id="experience" name="experience" value="<%= request.getParameter("experience") %>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="degree" class="required">Degree</label>
                    <input type="text" class="form-control" id="degree" name="degree" value="<%= request.getParameter("degree") %>" required>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="speciality" class="required">Speciality</label>
                    <input type="text" class="form-control" id="speciality" name="speciality" value="<%= request.getParameter("speciality") %>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="fee" class="required">Fee</label>
                    <input type="number" class="form-control" id="fee" name="fee" value="<%= request.getParameter("fee") %>" required>
                </div>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Update</button>
        </form>
    </div>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.4/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
