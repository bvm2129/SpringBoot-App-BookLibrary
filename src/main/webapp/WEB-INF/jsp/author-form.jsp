<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Author</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Add New Author</h1>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="/authors/save" method="post">
            <div class="form-group">
                <label for="name">Author Name</label>
                <input type="text" id="name" name="name" required>
            </div>

            <div class="form-group">
                <label for="nationality">Nationality</label>
                <input type="text" id="nationality" name="nationality" required>
            </div>

            <div class="nav">
                <button type="submit" class="btn btn-primary">Save Author</button>
                <a href="/books" class="btn">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
