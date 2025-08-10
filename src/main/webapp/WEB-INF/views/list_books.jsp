<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Book List</title>
    <style>
        table, th, td { border: 1px solid black; border-collapse: collapse; padding: 8px; }
    </style>
</head>
<body>
<h2>Books List</h2>

<!-- Search Form -->
<form action="/search" method="get">
    <input type="text" name="keyword" placeholder="Search by Title" />
    <input type="submit" value="Search" />
</form>

<!-- Navigation Links -->
<p>
    <a href="/add">Add New Book</a> |
    <a href="/available">Available Only</a>
</p>

<!-- Book Table -->
<table>
    <thead>
        <tr>
            <th>Title</th>
            <th>Author</th>
            <th>ISBN</th>
            <th>Price</th>
            <th>Genre</th>
            <th>Available</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="book" items="${books}">
            <tr>
                <td>${book.title}</td>
                <td>${book.author}</td>
                <td>${book.isbn}</td>
                <td>${book.price}</td>
                <td>${book.genre}</td>
                <td><c:out value="${book.available ? 'Yes' : 'No'}" /></td>
                <td>
                    <a href="/edit/${book.id}">Edit</a> |
                    <a href="/delete/${book.id}" onclick="return confirm('Are you sure?')">Delete</a> |
                    <a href="/toggle/${book.id}">Toggle</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
</body>
</html>
