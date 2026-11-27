
<%@ page import="java.util.List" %>
<%@ page import="com.jsp.entity.Product" %>

<!DOCTYPE html>
<html>
<head>
    <title>Product Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        table {
            width: 80%;
            margin: 30px auto;
            border-collapse: collapse;
            background-color: white;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border: 1px solid #ddd;
        }

        th {
            background-color: #2563eb;
            color: white;
        }

        tr:hover {
            background-color: #f1f5f9;
        }

        .edit-btn {
            background-color: #16a34a;
            color: white;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 4px;
        }

        .delete-btn {
            background-color: #dc2626;
            color: white;
            padding: 7px 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .add-btn {
            display: block;
            width: 120px;
            margin: 20px auto;
            padding: 10px;
            text-align: center;
            background-color: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
    </style>
</head>

<body>

    <h2>Product Details</h2>

    <a href="/mvc_crud/ins" class="add-btn">
        Add Product
    </a>

    <%
        List<Product> plist =
            (List<Product>) request.getAttribute("p");
    %>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Actions</th>
        </tr>

        <%
            if (plist != null) {
                for (Product pr : plist) {
        %>

        <tr>
            <td><%= pr.getId() %></td>
            <td><%= pr.getName() %></td>
            <td><%= pr.getPrice() %></td>
            <td><%= pr.getQuantity() %></td>

            <td>
                <a class="edit-btn"
                   href="/mvc_crud/edit/<%= pr.getId() %>">
                    Edit
                </a>

                <form action="/mvc_crud/delete/<%= pr.getId() %>"
                      method="post"
                      style="display:inline;">

                    <button type="submit" class="delete-btn">
                        Delete
                    </button>

                </form>
            </td>
        </tr>

        <%
                }
            }
        %>

    </table>

</body>
</html>
