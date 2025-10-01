<!DOCTYPE html>
<html lang="en">
<head>
    <title>Patient Details</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            background-image: url('./resource/images/doctor.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .container {
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent background for better readability */
            padding: 20px;
            border-radius: 10px;
        }
        .table th, .table td {
            color: #fff; /* White text for better contrast */
        }
    </style>
</head>
<body>

<div class="container mt-3">         
  <table class="table table-dark">
    <thead>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Contact</th>
        <th>Address</th>
        <th>Gender</th>
        <th>Age</th>
        <th>Allergy</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>${patient.id}</td>
        <td>${patient.name}</td>
        <td>${patient.contact}</td>
        <td>${patient.address}</td>
        <td>${patient.gender}</td>
        <td>${patient.age}</td>
        <td>${patient.allergy}</td>
      </tr>
    </tbody>
  </table>
</div>

</body>
</html>
