
USE library_db;

-- Q1. Display the total number of books issued to each member.
SELECT
    m.member_id,
    m.name,
    COUNT(i.issue_id) AS total_books_issued
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
GROUP BY m.member_id, m.name;


-- Q2. Display each member's name and the titles of books they have borrowed.
SELECT
    m.name AS member_name,
    b.title AS book_title
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
INNER JOIN books b
    ON i.book_id = b.book_id;


-- Q3. Find all books that are currently overdue and have not been returned.
SELECT
    m.name AS member_name,
    b.title AS book_title,
    i.issue_date,
    i.due_date
FROM issues i
INNER JOIN members m
    ON i.member_id = m.member_id
INNER JOIN books b
    ON i.book_id = b.book_id
WHERE i.due_date < CURDATE()
AND i.return_date IS NULL;


-- Q4. Display the most popular book category based on the number of issues.
SELECT
    c.category_name,
    COUNT(i.issue_id) AS total_issues
FROM categories c
INNER JOIN books b
    ON c.category_id = b.category_id
INNER JOIN issues i
    ON b.book_id = i.book_id
GROUP BY c.category_id, c.category_name
ORDER BY total_issues DESC
LIMIT 1;


-- Q5. Find members who have unpaid fines.
SELECT
    m.member_id,
    m.name,
    f.amount,
    f.paid_status
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
INNER JOIN fines f
    ON i.issue_id = f.issue_id
WHERE f.paid_status = 'UNPAID';


-- Q6. Display books that have never been issued.
SELECT
    b.book_id,
    b.title
FROM books b
LEFT JOIN issues i
    ON b.book_id = i.book_id
WHERE i.issue_id IS NULL;


-- Q7. Display the number of books available in each category.
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM categories c
LEFT JOIN books b
    ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;


-- Q8. Display the total number of currently borrowed books.
SELECT
    COUNT(*) AS currently_borrowed_books
FROM issues
WHERE return_date IS NULL;


-- Q9. Find members who have never borrowed any books.
SELECT
    m.member_id,
    m.name
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
WHERE i.issue_id IS NULL;


-- Q10. Display the top 5 most frequently issued books.
SELECT
    b.title,
    COUNT(i.issue_id) AS times_issued
FROM books b
INNER JOIN issues i
    ON b.book_id = i.book_id
GROUP BY b.book_id, b.title
ORDER BY times_issued DESC
LIMIT 5;


-- Q11. Display members who have borrowed more than one book.
SELECT
    m.member_id,
    m.name,
    COUNT(i.issue_id) AS total_issues
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(i.issue_id) > 1;


-- Q12. Calculate the total amount of unpaid fines.
SELECT
    SUM(amount) AS total_unpaid_fines
FROM fines
WHERE paid_status = 'UNPAID';


-- Q13. Display the number of books currently available for each book title.
SELECT
    title,
    total_copies,
    available_copies
FROM books
ORDER BY available_copies DESC;


-- Q14. Find all books that are due today.
SELECT
    b.title,
    m.name AS member_name,
    i.due_date
FROM issues i
INNER JOIN books b
    ON i.book_id = b.book_id
INNER JOIN members m
    ON i.member_id = m.member_id
WHERE i.due_date = CURDATE()
AND i.return_date IS NULL;


-- Q15. Calculate how many days each currently borrowed book has been with a member.
SELECT
    m.name AS member_name,
    b.title,
    DATEDIFF(CURDATE(), i.issue_date) AS days_borrowed
FROM issues i
INNER JOIN members m
    ON i.member_id = m.member_id
INNER JOIN books b
    ON i.book_id = b.book_id
WHERE i.return_date IS NULL;


-- Q16. Display the total number of issues for each book.
SELECT
    b.title,
    COUNT(i.issue_id) AS total_issues
FROM books b
LEFT JOIN issues i
    ON b.book_id = i.book_id
GROUP BY b.book_id, b.title;


-- Q17. Find categories that do not contain any books.
SELECT
    c.category_id,
    c.category_name
FROM categories c
LEFT JOIN books b
    ON c.category_id = b.category_id
WHERE b.book_id IS NULL;


-- Q18. Display all members who have at least one unpaid fine.
SELECT
    m.member_id,
    m.name,
    SUM(f.amount) AS total_unpaid_amount
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
INNER JOIN fines f
    ON i.issue_id = f.issue_id
WHERE f.paid_status = 'UNPAID'
GROUP BY m.member_id, m.name;


-- Q19. Display the average number of days taken to return books.
SELECT
    AVG(DATEDIFF(return_date, issue_date)) AS average_borrowing_days
FROM issues
WHERE return_date IS NOT NULL;


-- Q20. Display the number of paid and unpaid fines separately.
SELECT
    paid_status,
    COUNT(fine_id) AS total_fines,
    SUM(amount) AS total_amount
FROM fines
GROUP BY paid_status;
