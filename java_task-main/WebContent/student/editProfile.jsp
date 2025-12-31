<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.student.model.Student" %>

<%
    Student student = (Student) request.getAttribute("student");

    if (student == null) {
        response.sendRedirect(request.getContextPath() + "/student");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#f4f6f9;
            padding:40px;
        }
        .container{
            background:#fff;
            width:400px;
            margin:auto;
            padding:25px;
            border-radius:8px;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
        }
        input{
            width:100%;
            padding:8px;
            margin:8px 0;
        }
        button{
            padding:10px;
            width:100%;
            background:#ff9800;
            color:#fff;
            border:none;
            cursor:pointer;
        }
        button:hover{
            background:#fb8c00;
        }
        .back-link{
            display:block;
            margin-top:15px;
            text-decoration:none;
            color:#2196F3;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Edit My Profile</h2>

    <form action="<%= request.getContextPath() %>/student" method="post">

        <input type="hidden" name="studentId" value="<%= student.getStudentId() %>">

        <label>Name</label>
        <input type="text" name="name" value="<%= student.getName() %>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%= student.getEmail() %>" required>

        <label>Course</label>
        <input type="text" name="course" value="<%= student.getCourse() %>">

        <label>Phone</label>
        <input type="text" name="phone" value="<%= student.getPhone() %>">

        <button type="submit">Update Profile</button>

    </form>

    <a class="back-link" href="<%= request.getContextPath() %>/student">← Back to Profile</a>

</div>

</body>
</html>
