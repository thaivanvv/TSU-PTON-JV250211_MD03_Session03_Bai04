<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Project List</title>
    <style>
        .addBtn{
            width: 120px;
            height: 30px;
            background-color: #60bf60;
            color: white;
            border-radius: 5px;
            border: none;
            margin-left: 30px;
        }
        h1{
            line-height: 35px;
            text-align: center;
        }
        table{
            width: 90%;
            border: 1px solid black;
            margin-left: 30px;
        }
        thead{
            background-color: #3a89a5;
            color: white;
            padding-left: 10px;
        }
        tr{
            border-bottom: 1px solid black;
        }
        tr:hover{
            background-color: #3a89a5;
        }
        td{

            padding-left: 10px;
            padding-right: 10px;
        }
        .btnContainer{
            display: flex;
            gap: 5px;
        }
        .btn{
            width: 80px;
            background-color: darkgreen;
            border-radius: 5px;
        }
        a{
            text-decoration: none;
            color: white;
        }
    </style>
</head>
<body>
<button class="addBtn"><a href="layout/addProject.jsp">Add New Project</a></button>
<h1>Project List</h1>
<table>
    <thead>
    <tr>
        <td>ID</td>
        <td>NAME</td>
        <td>DESCRIPTION</td>
        <td>IMAGE</td>
        <td>ACTION</td>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="project" items="${projects}" varStatus="loop">
        <tr>
            <td><c:out value="${loop.index + 1}"/></td>
            <td><c:out value="${project.name}"/></td>
            <td><c:out value="${project.description}"/></td>
            <td><c:out value="${project.image}"/></td>
            <td class="btnContainer">
                <button class="btn"><a href="/EditProject?id=${project.id}">Edit</a></button>
                <button class="btn"><a href="/ProjectServlet?active=del&id=${project.id}">Del</a></button>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
