const http = require("node:http");
const fs = require("node:fs");
const path = require("node:path");
require("dotenv").config();

const PORT = process.env.PORT || 3000;

const booksPath = path.join(__dirname, "books.json");

const server = http.createServer((req, res) => {

    // GET all books
    if (req.method === "GET" && req.url === "/books") {

        try {
            const data = fs.readFileSync(booksPath, "utf8");
            const books = JSON.parse(data);

            res.writeHead(200, {
                "Content-Type": "application/json"
            });

            res.end(JSON.stringify(books));

        } catch (error) {
            res.writeHead(500, {
                "Content-Type": "application/json"
            });

            res.end(JSON.stringify({
                message: "Unable to retrieve books"
            }));
        }

    } else {
        res.writeHead(404, {
            "Content-Type": "application/json"
        });

        res.end(JSON.stringify({
            message: "Route not found"
        }));
    }
});

server.listen(PORT, () => {
    console.log(`Library API running at http://localhost:${PORT}`);
});