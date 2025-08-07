<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Add Project</title>
    <style>
        body{
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        form{
            display: flex;
            flex-direction: column;
            gap: 5px;
            padding: 10px;
            width: 350px;
            background-color: #95d0e6;
        }
        button{
            height: 40px;
            background-color: #60bf60;
            border-radius: 5px;
        }
        input{
            height: 40px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
<h1>Add New Project</h1>
<form action="/EditProject" method="post">
    <input type="hidden" name="id" value="${project.id}">
        <label for="name">Name: </label>
        <input type="text" name="name" value="${project.name}" required>

        <label for="desc">Description: </label>
        <input type="text" name="description" value="${project.description}" required>

        <label for="img">Image URL: </label>
        <input type="text" name="img" value="${project.image}" required>
    <button type="submit">Edit project</button>
</form>
</body>
</html>
