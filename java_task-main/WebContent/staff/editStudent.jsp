<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.student.model.Student" %>

<%
    Student s = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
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
        .back{
            display:block;
            margin-bottom:15px;
            text-decoration:none;
            color:#2196F3;
        }
    </style>
</head>
<body>

<div class="container">

    <a class="back" href="<%= request.getContextPath() %>/staff?action=list">← Back to list</a>

    <h2>Edit Student</h2>

    <form action="<%= request.getContextPath() %>/staff" method="post">

        <input type="hidden" name="action" value="update">
        <input type="hidden" name="studentId" value="<%= (s != null) ? s.getStudentId() : "" %>">

        <label>Name</label>
        <input type="text" name="name" value="<%= (s != null) ? s.getName() : "" %>" required>

        <label>Email</label>
        <input type="email" name="email" value="<%= (s != null) ? s.getEmail() : "" %>" required>

        <label>Course</label>
        <input type="text" name="course" value="<%= (s != null) ? s.getCourse() : "" %>">

        <label>Phone</label>
        <input type="text" name="phone" value="<%= (s != null) ? s.getPhone() : "" %>">

        <button type="submit">Update Student</button>

    </form>

</div>

</body>
</html>
