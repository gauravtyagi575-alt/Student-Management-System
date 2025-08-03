<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <h2 class="text-center text-warning mb-4 fw-bold">Edit Student</h2>

    <form action="/update" method="post" class="border p-4 shadow rounded bg-light">
        <input type="hidden" name="id" value="${student.id}"/>

        <div class="mb-3">
            <label class="form-label">Name:</label>
            <input type="text" name="name" value="${student.name}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Roll No:</label>
            <input type="text" name="rollNo" value="${student.rollNo}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Course:</label>
            <input type="text" name="course" value="${student.course}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Gender:</label>
            <select name="gender" class="form-select" required>
                <option value="Male" ${student.gender == 'Male' ? 'selected="selected"' : ''}>Male</option>
                <option value="Female" ${student.gender == 'Female' ? 'selected="selected"' : ''}>Female</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Email:</label>
            <input type="email" name="email" value="${student.email}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Phone:</label>
            <input type="text" name="phone" value="${student.phone}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">Address:</label>
            <input type="text" name="address" value="${student.address}" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label class="form-label">DOB:</label>
            <input type="date" name="dob" value="${student.dob}" class="form-control" required/>
        </div>

        <div class="d-flex justify-content-between">
            <button type="submit" class="btn btn-primary">Update</button>
            <a href="/students" class="btn btn-secondary">Back to List</a>
        </div>
    </form>
</div>

<!-- Bootstrap JS (optional for some features) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
