const fs = require("node:fs");
const path = require("node:path");

// Get the location of books.json
const filePath = path.join(__dirname, "books.json");

// Read books from JSON file
function getBooks() {
    const data = fs.readFileSync(filePath, "utf8");
    return JSON.parse(data);
}

// Save books to JSON file
function saveBooks(books) {
    fs.writeFileSync(filePath, JSON.stringify(books, null, 2));
}

// Get command-line arguments
const command = process.argv[2];

// List all books
if (command === "list") {

    const books = getBooks();
    console.log(books);

// Add a new book
} else if (command === "add") {

    const title = process.argv[3];
    const author = process.argv[4];

    if (!title || !author) {
        console.log('Usage: node books.js add "Book Title" "Author"');
        process.exit(1);
    }

    const books = getBooks();

    const newBook = {
        id: books.length
            ? Math.max(...books.map(book => book.id)) + 1
            : 1,
        title: title,
        author: author
    };

    books.push(newBook);

    saveBooks(books);

    console.log("Book added successfully!");

} else {
    console.log("Available commands: list, add");
}