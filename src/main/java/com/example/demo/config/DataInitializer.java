package com.example.demo.config;

import com.example.demo.entity.Author;
import com.example.demo.entity.Book;
import com.example.demo.repository.AuthorRepository;
import com.example.demo.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Override
    public void run(String... args) throws Exception {
        if (authorRepository.count() == 0) {
            List<Author> authors = Arrays.asList(
                new Author("J.K. Rowling", "British"),
                new Author("George R.R. Martin", "American"),
                new Author("J.R.R. Tolkien", "British"),
                new Author("Stephen King", "American"),
                new Author("Haruki Murakami", "Japanese"),
                new Author("Agatha Christie", "British"),
                new Author("Ernest Hemingway", "American"),
                new Author("Fyodor Dostoevsky", "Russian"),
                new Author("Gabriel García Márquez", "Colombian"),
                new Author("Leo Tolstoy", "Russian")
            );
            authorRepository.saveAll(authors);

            List<Book> books = Arrays.asList(
                new Book("Harry Potter and the Philosopher's Stone", "9780747532699", "Fantasy", authors.get(0)),
                new Book("A Game of Thrones", "9780553103540", "Epic Fantasy", authors.get(1)),
                new Book("The Hobbit", "9780261102217", "Fantasy", authors.get(2)),
                new Book("The Shining", "9780385121675", "Horror", authors.get(3)),
                new Book("Norwegian Wood", "9784062036535", "Fiction", authors.get(4)),
                new Book("Murder on the Orient Express", "9780007119318", "Mystery", authors.get(5)),
                new Book("The Old Man and the Sea", "9780684801223", "Literary Fiction", authors.get(6)),
                new Book("Crime and Punishment", "9780140449136", "Psychological Fiction", authors.get(7)),
                new Book("One Hundred Years of Solitude", "9780060883287", "Magical Realism", authors.get(8)),
                new Book("War and Peace", "9780199232178", "Historical Fiction", authors.get(9))
            );
            bookRepository.saveAll(books);
        }
    }
}
