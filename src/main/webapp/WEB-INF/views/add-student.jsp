<html>
<head>
    <title>Add Student</title>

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

        h2 {
            margin-bottom: 20px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            background: #27ae60;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #1e8449;
        }

        a {
            display: inline-block;
            margin-top: 10px;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>➕ Add Student</h2>

    <form action="/students/save" method="post">
        <input type="text" name="name" placeholder="Enter name" required/>
        <input type="email" name="email" placeholder="Enter email" required/>

        <button type="submit">Save</button>
    </form>

    <a href="/students">⬅ Back</a>
</div>

</body>
</html>