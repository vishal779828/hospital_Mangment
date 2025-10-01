<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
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
        .text-center{
        color: blue;}
    </style>

<div class="container mt-3">
    <h2 class="text-center">Patient List</h2>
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
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${patients}" var="patient">
                <tr>
                    <td>${patient.id}</td>
                    <td>${patient.name}</td>
                    <td>${patient.contact}</td>
                    <td>${patient.address}</td>
                    <td>${patient.gender}</td>
                    <td>${patient.age}</td>
                    <td>${patient.allergy}</td>
                    <td>
                        <a href="update_patient?id=${patient.id}&name=${patient.name}&contact=${patient.contact}&address=${patient.address}&gender=${patient.gender}&age=${patient.age}&allergy=${patient.allergy}" class="btn btn-sm btn-warning">Edit</a>
                        <a href="deletepatient?id=${patient.id}" class="btn btn-sm btn-danger">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
