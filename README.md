# Spring Boot Library Management Application

## 1. Entity Relationship Design

The application is built around two primary entities: **Book** and **Author**. The design follows a standard relational database model, mapped using JPA/Hibernate annotations.

### Relationship: One-to-Many / Many-to-One
- **Author (One):** An author can write multiple books. This is represented by a `@OneToMany` relationship mapped by the `author` field in the `Book` entity.
- **Book (Many):** Each book is written by exactly one author. This is represented by a `@ManyToOne` relationship in the `Book` entity, joining on the `author_id` column.

### Entity Attributes
- **Author:**
  - `id` (Primary Key, Auto-Increment)
  - `name` (String, Non-null)
  - `nationality` (String)
- **Book:**
  - `id` (Primary Key, Auto-Increment)
  - `title` (String, Non-null)
  - `isbn` (String, Unique, Non-null)
  - `genre` (String)
  - `author_id` (Foreign Key referencing `authors.id`)

---

## 2. Implementation Details for Core Operations

The application follows the MVC (Model-View-Controller) architecture using Spring MVC, Spring Data JPA, and JSP for the view layer.

### Create Operation (Add Author / Add Book)
**Code snippet (BookController.java):**
```java
@PostMapping("/books/save")
public String saveBook(@ModelAttribute("book") Book book, Model model) {
    try {
        bookService.saveBook(book);
        return "redirect:/books";
    } catch (DataIntegrityViolationException e) {
        model.addAttribute("error", "Integrity violation: ISBN might already exist.");
        model.addAttribute("authors", authorService.getAllAuthors());
        return "book-form";
    }
}
```
**Details:** Form data is captured using `@ModelAttribute`. The application attempts to save the entity via the `BookService`. If a duplicate ISBN is entered, a `DataIntegrityViolationException` is caught, and an error message is returned to the view.

### Read Operation (List Books)
**Code snippet (BookController.java):**
```java
@GetMapping("/books")
public String listBooks(Model model) {
    List<Book> books = bookService.getAllBooksWithAuthors();
    model.addAttribute("books", books);
    return "book-list";
}
```
**Details:** The `BookService` queries the database for all books, including their associated authors (using eager fetching). The list is then attached to the `Model` object and rendered dynamically in the `book-list.jsp` page using JSTL tags.

### Update Operation (Edit Book)
**Code snippet (BookController.java):**
```java
@GetMapping("/books/edit/{id}")
public String showEditForm(@PathVariable("id") Long id, Model model) {
    Book book = bookService.getBookById(id);
    model.addAttribute("book", book);
    model.addAttribute("authors", authorService.getAllAuthors());
    return "book-form";
}
```
**Details:** A `@PathVariable` extracts the ID from the URL. The existing book is fetched and pre-populated into the `book-form.jsp` model. Submitting the form leverages the same `/books/save` endpoint, where Spring Data JPA's `save()` method intelligently updates the existing record instead of creating a new one since the ID is present.

---

## 3. Challenges Faced & Solutions

1. **Handling Unique Constraints & Data Integrity:**
   - *Challenge:* Books must have a unique ISBN. When a user submits a form with an existing ISBN, it triggers an unhandled 500 Server Error.
   - *Solution:* Implemented explicit `try-catch` blocks in the controller to catch `DataIntegrityViolationException`. This gracefully catches database constraint violations and returns the user to the form with a user-friendly error message.

2. **Transitioning from In-Memory to Persistent Database:**
   - *Challenge:* The project was initially prototyped using an in-memory H2 database, which resets data on every restart. 
   - *Solution:* Modified `pom.xml` to include `mysql-connector-j` and updated `application.properties` with MySQL connection strings. Configured Hibernate (`spring.jpa.hibernate.ddl-auto=update`) to automatically create and update the production schema without data loss.

3. **Form Handling with Relational Objects:**
   - *Challenge:* Creating a book requires linking it to an existing author from the UI.
   - *Solution:* Passed a list of all `authors` to the `book-form` model. Used a `<form:select>` dropdown in the JSP to bind the selected Author's ID to the Book entity before submission.

---
