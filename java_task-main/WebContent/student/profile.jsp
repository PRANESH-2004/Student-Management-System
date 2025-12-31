<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.student.model.Student" %>

<%
    Student s = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile</title>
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
            background:#4CAF50;
            color:#fff;
            border:none;
            cursor:pointer;
        }
        button:hover{
            background:#43a047;
        }
        .top-links a{
            text-decoration:none;
            color:#2196F3;
            margin-right:15px;
            font-weight:bold;
        }
    </style>
</head>
<body>

<div class="container">

    <div class="top-links">
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
        <a href="<%= request.getContextPath() %>/student">Refresh</a>
    </div>

    <h2>My Profile</h2>

    <form action="<%= request.getContextPath() %>/student" method="post">

        <label>Name</label>
        <input type="text" name="name" value="<%= (s != null) ? s.getName() : "" %>">

        <label>Email</label>
        <input type="email" name="email" value="<%= (s != null) ? s.getEmail() : "" %>">

        <label>Course</label>
        <input type="text" name="course" value="<%= (s != null) ? s.getCourse() : "" %>">

        <label>Phone</label>
        <input type="text" name="phone" value="<%= (s != null) ? s.getPhone() : "" %>">

        <button type="submit">Update Profile</button>

    </form>

</div>

</body>
</html>
