<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List, com.student.model.Student" %>

<%
    List<Student> students = (List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Students</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#f4f6f9;
            padding:40px;
        }
        .container{
            background:#fff;
            width:80%;
            margin:auto;
            padding:25px;
            border-radius:8px;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
        }
        table{
            width:100%;
            border-collapse:collapse;
            margin-top:15px;
        }
        th, td{
            padding:10px;
            border:1px solid #ddd;
            text-align:center;
        }
        th{
            background:#2196F3;
            color:white;
        }
        tr:nth-child(even){
            background:#f9f9f9;
        }
        .top-links a{
            text-decoration:none;
            color:#2196F3;
            margin-right:15px;
            font-weight:bold;
        }
        .btn-edit{ color:#ff9800; }
        .btn-delete{ color:#f44336; }
    </style>
</head>
<body>

<div class="container">

    <div class="top-links">
        <a href="<%= request.getContextPath() %>/logout">Logout</a>
        <a href="<%= request.getContextPath() %>/staff?action=addForm">Add Student</a>
    </div>

    <h2>Student List</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>

        <% if (students != null) {
            for (Student s : students) { %>
        <tr>
            <td><%= s.getStudentId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getEmail() %></td>
            <td><%= s.getCourse() %></td>
            <td><%= s.getPhone() %></td>
            <td>
                <a class="btn-edit"
                   href="<%= request.getContextPath() %>/staff?action=editForm&id=<%= s.getStudentId() %>">Edit</a> |
                <a class="btn-delete"
                   href="<%= request.getContextPath() %>/staff?action=delete&id=<%= s.getStudentId() %>"
                   onclick="return confirm('Delete this student?')">Delete</a>
            </td>
        </tr>
        <% } } %>

    </table>

</div>

</body>
</html>
