<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>Edit Book</title>
    <style>
        label {
            display: inline-block;
            width: 100px;
            margin-top: 10px;
        }
        .error {
            color: red;
            margin-left: 10px;
        }
    </style>
</head>
<body>
<h2>Edit Book</h2>

<form:form modelAttribute="book" method="post" action="/update">
    <form:hidden path="id" />

    <div>
        <label>Title:</label>
        <form:input path="title" />
        <form:errors path="title" cssClass="error" />
    </div>

    <div>
        <label>Author:</label>
        <form:input path="author" />
        <form:errors path="author" cssClass="error" />
    </div>

    <div>
        <label>ISBN:</label>
        <form:input path="isbn" />
        <form:errors path="isbn" cssClass="error" />
    </div>

    <div>
        <label>Price:</label>
        <form:input path="price" />
        <form:errors path="price" cssClass="error" />
    </div>

    <div>
        <label>Genre:</label>
        <form:select path="genre">
            <form:option value="">--Select Genre--</form:option>
            <form:option value="Fiction" />
            <form:option value="Science" />
            <form:option value="History" />
            <form:option value="Technology" />
            <form:option value="Other" />
        </form:select>
        <form:errors path="genre" cssClass="error" />
    </div>

    <div style="margin-top: 15px;">
        <input type="submit" value="Update Book" />
    </div>
</form:form>

<p><a href="/">Back to List</a></p>
</body>
</html>
