<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        
    </style>
</head>
<body>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<div class="container mt-3">
    <h2 class="text-center">Doctor List</h2>
    <table class="table table-dark">
        <thead>
            <tr>
                <th>Doctor ID</th>
                <th>Name</th>
                <th>Contact</th>
                <th>Experience</th>
                <th>Degree</th>
                <th>Speciality</th>
                <th>Fee</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${doctors}" var="doc">
                <tr>
                    <td>${doc.id}</td>
                    <td>${doc.name}</td>
                    <td>${doc.contact}</td>
                    <td>${doc.experience}</td>
                    <td>${doc.degree}</td>
                    <td>${doc.speciality}</td>
                    <td>${doc.fee}</td>
                    <td>
         				<a href="update?id=${doc.id}&name=${doc.name}&contact=${doc.contact}&experience=${doc.experience}&degree=${doc.degree}&speciality=${doc.speciality}&fee=${doc.fee}" class="btn btn-sm btn-warning">Edit</a>
          
                        <a href="delete?id=${doc.id}" class="btn btn-sm btn-danger">Delete</a>
                        
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
