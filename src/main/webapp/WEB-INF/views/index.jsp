<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Student Management System</title>
    
    <!-- ✅ Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
    <div class="container mt-5">
        <h2 class="mb-4 text-center text-primary fw-bold">All Students</h2>

        <!-- ✅ Add Button -->
        <div class="mb-3 text-end">
            <a href="add" class="btn btn-success">+ Add New Student</a>
        </div>

        <!-- ✅ Table -->
        <table class="table table-bordered table-hover table-striped shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Roll No</th>
                    <th>Course</th>
                    <th>Gender</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>DOB</th>
                    <th>Registered</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="student" items="${students}">
                    <tr>
                        <td>${student.id}</td>
                        <td>${student.name}</td>
                        <td>${student.rollNo}</td>
                        <td>${student.course}</td>
                        <td>${student.gender}</td>
                        <td>${student.email}</td>
                        <td>${student.phone}</td>
                        <td>${student.address}</td>
                        <td>${student.dob}</td>
                        <td>${student.registrationDate}</td>
                        <td>
                            <a href="edit/${student.id}" class="btn btn-sm btn-warning me-1">Edit</a>
                            <a href="delete/${student.id}" class="btn btn-sm btn-danger"
                               onclick="return confirm('Are you sure you want to delete this student?');">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- ✅ Bootstrap JS Bundle (Optional for interactivity) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
