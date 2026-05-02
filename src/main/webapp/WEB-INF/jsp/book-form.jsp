<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${book.id == null ? 'Add New Book' : 'Update Book'}</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>${book.id == null ? 'Add New Book' : 'Update Book'}</h1>
        
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="/books/save" method="post">
            <input type="hidden" name="id" value="${book.id}">
            
            <div class="form-group">
                <label for="title">Book Title</label>
                <input type="text" id="title" name="title" value="${book.title}" required>
            </div>

            <div class="form-group">
                <label for="isbn">ISBN</label>
                <input type="text" id="isbn" name="isbn" value="${book.isbn}" required>
            </div>

            <div class="form-group">
                <label for="genre">Genre</label>
                <input type="text" id="genre" name="genre" value="${book.genre}" required>
            </div>

            <div class="form-group">
                <label for="author">Author</label>
                <select id="author" name="author.id" required>
                    <option value="">Select an Author</option>
                    <c:forEach var="author" items="${authors}">
                        <option value="${author.id}" ${book.author != null && book.author.id == author.id ? 'selected' : ''}>
                            ${author.name} (${author.nationality})
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="nav">
                <button type="submit" class="btn btn-primary">Save Book</button>
                <a href="/books" class="btn">Cancel</a>
            </div>
        </form>
    </div>
</body>
</html>
