const http = require("node:http");

const server = http.createServer((req, res) => {
    res.writeHead(200, {
        "Content-type" : "text/plain"});

        res.end("hello from Node.js server!");
    });

    server.listen(3000, () => {
        console.log("Server is running on prt 3000");
});