CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,
    join_date DATE NOT NULL DEFAULT (CURRENT_DATE)
);


CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category_id INT NOT NULL,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1,

    CONSTRAINT chk_total_copies
        CHECK (total_copies >= 0),

    CONSTRAINT chk_available_copies
        CHECK (available_copies >= 0
               AND available_copies <= total_copies),

    CONSTRAINT fk_books_category

        FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);


CREATE TABLE issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,

    CONSTRAINT chk_due_date
        CHECK (due_date >= issue_date),

    CONSTRAINT chk_return_date
        CHECK (return_date IS NULL
               OR return_date >= issue_date),

    CONSTRAINT fk_issues_member
        FOREIGN KEY (member_id)
        REFERENCES members(member_id),

    CONSTRAINT fk_issues_book
        FOREIGN KEY (book_id)
        REFERENCES books(book_id)
);



CREATE TABLE fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT NOT NULL UNIQUE,
    amount DECIMAL(8,2) NOT NULL,
    paid_status VARCHAR(10) NOT NULL DEFAULT 'UNPAID',

    CONSTRAINT chk_fine_amount
        CHECK (amount > 0),

    CONSTRAINT chk_paid_status
        CHECK (paid_status IN ('PAID', 'UNPAID')),

    CONSTRAINT fk_fines_issue
        FOREIGN KEY (issue_id)
        REFERENCES issues(issue_id)
);


INSERT INTO categories (category_name)
VALUES
('Programming'),
('Database'),
('Networking'),
('Fiction');

INSERT INTO members (name, email, phone)
VALUES
('Arif', 'arif@gmail.com', '9876543210'),
('Abdul', 'abdul@gmail.com', '9876543211');

INSERT INTO books
(title, author, category_id, total_copies, available_copies)
VALUES
('Java Basics', 'James Gosling', 1, 5, 5),
('SQL Fundamentals', 'John Smith', 2, 3, 3);