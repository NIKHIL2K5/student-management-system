<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Students</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 40px;
        }

        h2 {
            color: #333;
        }

        table {
            border-collapse: collapse;
            width: 70%;
            background: white;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #2c3e50;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        a {
            text-decoration: none;
            color: #3498db;
            font-weight: bold;
        }

        a:hover {
            color: #21618c;
        }

        .btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 15px;
            background-color: #27ae60;
            color: white;
            border-radius: 5px;
        }

        .btn:hover {
            background-color: #1e8449;
        }

        .edit-link {
            color: #e67e22;
        }

        .edit-link:hover {
            color: #ca6f1e;
        }
    </style>
</head>

<body>

<h2>🎓 Student List</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Action</th>
    </tr>

    <c:forEach var="s" items="${students}">
        <tr>
            <td>${s.id}</td>
            <td>${s.name}</td>
            <td>${s.email}</td>
            <td>
                <a class="edit-link" href="/students/edit/${s.id}">Edit</a>
            </td>
        </tr>
    </c:forEach>

</table>

<br/>

<a class="btn" href="/students/add">➕ Add Student</a>

</body>
</html>