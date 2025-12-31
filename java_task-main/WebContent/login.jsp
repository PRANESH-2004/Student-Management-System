<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#f4f6f9;
            padding:40px;
        }
        .container{
            background:#fff;
            width:350px;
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
            background:#2196F3;
            color:#fff;
            border:none;
            cursor:pointer;
        }
        button:hover{
            background:#1e88e5;
        }
        .error{
            color:red;
            margin-top:10px;
            text-align:center;
        }
    </style>
</head>
<body>

<div class="container">

    <h2>Login</h2>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <label>Username</label>
        <input type="text" name="username" required>

        <label>Password</label>
        <input type="password" name="password" required>

        <button type="submit">Login</button>
    </form>

    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>

</div>

</body>
</html>
