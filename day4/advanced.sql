CREATE OR REPLACE VIEW overdue_books AS
    -> SELECT
    ->     i.issue_id,
    ->     m.member_id,
    ->     m.name AS member_name,
    ->     b.book_id,
    ->     b.title AS book_title,
    ->     i.issue_date,
    ->     i.due_date,
    ->     DATEDIFF(CURDATE(), i.due_date) AS days_overdue
    -> FROM issues i
    -> JOIN members m
    ->     ON i.member_id = m.member_id
    -> JOIN books b
    ->     ON i.book_id = b.book_id
    -> WHERE
    ->     i.return_date IS NULL
    ->     AND i.due_date < CURDATE();

    CREATE OR REPLACE VIEW member_summary AS
SELECT
    m.member_id,
    m.name AS member_name,
    m.email,
    COUNT(i.issue_id) AS total_books_issued,
    SUM(
        CASE
            WHEN i.issue_id IS NOT NULL
                 AND i.return_date IS NULL
            THEN 1
            ELSE 0
        END
    ) AS currently_borrowed,
    SUM(
        CASE
            WHEN i.return_date IS NOT NULL
            THEN 1
            ELSE 0
        END
    ) AS books_returned
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
GROUP BY
    m.member_id,
    m.name,
    m.email;


    -- ==========================================
-- TASK 3: CREATE TRIGGER
-- Automatically decreases available_copies
-- whenever a new issue record is inserted.
-- ==========================================

DROP TRIGGER IF EXISTS reduce_available_copies;

DELIMITER $$

CREATE TRIGGER reduce_available_copies
BEFORE INSERT ON issues
FOR EACH ROW
BEGIN

    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id
      AND available_copies > 0;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Book does not exist or no copies are available';
    END IF;

END$$

DELIMITER ;


-- Check whether the trigger exists
SHOW TRIGGERS;



-- ==========================================
-- TASK 3: CREATE TRIGGER
-- Automatically decreases available_copies
-- whenever a new issue record is inserted.
-- ==========================================

DROP TRIGGER IF EXISTS reduce_available_copies;

DELIMITER $$

CREATE TRIGGER reduce_available_copies
BEFORE INSERT ON issues
FOR EACH ROW
BEGIN

    UPDATE books
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id
      AND available_copies > 0;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Book does not exist or no copies are available';
    END IF;

END$$

DELIMITER ;


-- Check whether the trigger exists
SHOW TRIGGERS;


-- ==========================================
-- TASK 4: CREATE STORED PROCEDURE
-- issue_book(member_id, book_id)
-- Uses a transaction to safely issue a book.
-- ==========================================

DROP PROCEDURE IF EXISTS issue_book;

DELIMITER $$

CREATE PROCEDURE issue_book(
    IN p_member_id INT,
    IN p_book_id INT
)
BEGIN

    DECLARE v_member_status VARCHAR(20);
    DECLARE v_available_copies INT;
    DECLARE v_not_found BOOLEAN DEFAULT FALSE;

    -- Handle errors and rollback the transaction
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Handle a missing book record
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = TRUE;

    START TRANSACTION;

    -- Check whether member exists
    SELECT COUNT(*)
    INTO @member_exists
    FROM members
    WHERE member_id = p_member_id;

    IF @member_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Member does not exist';
    END IF;

    -- Check member status
    SELECT status
    INTO v_member_status
    FROM members
    WHERE member_id = p_member_id;

    IF v_member_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Member is inactive';
    END IF;

    -- Check book availability and lock its row
    SELECT available_copies
    INTO v_available_copies
    FROM books
    WHERE book_id = p_book_id
    FOR UPDATE;

    IF v_not_found THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Book does not exist';
    END IF;

    IF v_available_copies <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No copies available';
    END IF;

    -- Insert the issue record
    -- Trigger automatically reduces available_copies.
    INSERT INTO issues (
        member_id,
        book_id,
        issue_date,
        due_date,
        issue_status
    )
    VALUES (
        p_member_id,
        p_book_id,
        CURDATE(),
        DATE_ADD(CURDATE(), INTERVAL 14 DAY),
        'ISSUED'
    );

    -- Save changes
    COMMIT;

END$$

DELIMITER ;


-- Check procedure
SHOW PROCEDURE STATUS
WHERE Db = 'library_db';


CREATE INDEX idx_book_title
ON books(title);

EXPLAIN
SELECT book_id, title
FROM books
WHERE title LIKE 'Java%';