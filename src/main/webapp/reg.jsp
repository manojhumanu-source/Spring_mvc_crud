
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Product</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f9;
        margin: 0;
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #2563eb;
    }

    form {
        width: 350px;
        margin: 30px auto;
        padding: 25px;
        background: white;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 8px 0 15px;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    input[type="submit"] {
        background-color: #2563eb;
        color: white;
        border: none;
        cursor: pointer;
        font-weight: bold;
    }

    input[type="submit"]:hover {
        background-color: #1d4ed8;
    }
</style>

</head>

<body>

    <h2>Register Product</h2>

    <form action="/mvc_crud/save" method="post">

        Name:
        <input type="text" name="name" required>

        Price:
        <input type="number" name="price" min="0"
               step="0.01" required>

        Quantity:
        <input type="number" name="quantity" min="0"
               step="1" required>

        <input type="submit" value="Save">

    </form>

</body>
</html>
