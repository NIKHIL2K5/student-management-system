<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Edit Student</title>

    <style>
        body {
            font-family: Arial;
            background: #f4f6f9;
            margin: 40px;
        }

        .container {
            background: white;
            padding: 25px;
            width: 400px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            background: #e67e22;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #ca6f1e;
        }

        a {
            display: inline-block;
            margin-top: 10px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>✏ Edit Student</h2>

    <form action="/students/update" method="post">
        
        <!-- Hidden ID (VERY IMPORTANT) -->
        <input type="hidden" name="id" value="${student.id}" />

        <input type="text" name="name" value="${student.name}" required />
        <input type="email" name="email" value="${student.email}" required />

        <button type="submit">Update</button>
    </form>

    <a href="/students">⬅ Back</a>
</div>

</body>
</html>