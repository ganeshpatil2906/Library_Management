 model.addAttribute("books", bookRepository.findAll());
This line is used inside a Spring MVC controller method to pass data from the backend to the frontend view.
bookRepository.findAll()
Fetches all records from the Book table in the database.
Returns a List<Book> containing every book object.
model.addAttribute("books", ...)
Adds the list of books to the Spring MVC Model object with the key "books".
This makes the data accessible in the view (e.g., JSP, Thymeleaf) using ${books}.
--------------------------------------------------------------------------------------------------------------------------------------
model.addAttribute("book", bookRepository.findById(id).orElse(null));
model.addAttribute("book", bookRepository.findById(id).orElse(null));
This line is used in a Spring MVC controller to fetch a single book from the database (by its ID) and pass it to the view.
bookRepository.findById(id)
Retrieves a book by its primary key (id).
Returns an Optional<Book> because the book might not exist.
.orElse(null)
If a book with the given id exists → returns the Book object.
If not found → returns null.
model.addAttribute("book", ...)
Adds the fetched book to the Model object with the key "book".
The view (JSP/Thymeleaf) can access it using ${book}.
