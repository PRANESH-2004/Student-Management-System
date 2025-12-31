<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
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

    <h2>Add Student</h2>

    <form action="<%= request.getContextPath() %>/staff" method="post">
        <input type="hidden" name="action" value="add">

        <label>Name</label>
        <input type="text" name="name" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Course</label>
        <input type="text" name="course">

        <label>Phone</label>
        <input type="text" name="phone">

        <button type="submit">Add Student</button>
    </form>

</div>

</body>
</html>
