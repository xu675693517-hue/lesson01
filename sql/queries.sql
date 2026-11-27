USE lesson01_bookshop;

-- Q1 缺货图书。预期 2 行：小城书信、沿山而行，库存均为 0。
SELECT title, stock
FROM books
WHERE stock = 0
ORDER BY id;

-- Q2 最高价的三本书。同价按 id 升序，预期：渡口档案、沿山而行、天文观测手记。
SELECT title, price
FROM books
ORDER BY price DESC, id ASC
LIMIT 3;

-- Q3 价格在 20 至 40 元之间的书。预期 6 行，包含 20.00 和 40.00。
SELECT title, price
FROM books
WHERE price BETWEEN 20.00 AND 40.00
ORDER BY price ASC, id ASC;

-- Q4 按外键查每本书的作者。预期 8 行，每位作者对应 2 本书。
SELECT b.title, a.name AS author, b.price
FROM books AS b
JOIN authors AS a ON a.id = b.author_id
ORDER BY b.id;

-- Q5 给河岸灯影扣减 1 本库存。首次执行预期从 6 变为 5，实际更新 1 行。
START TRANSACTION;
SET @stock_target_id = (SELECT id FROM books WHERE title = '河岸灯影');

SELECT id, title, stock AS stock_before
FROM books
WHERE id = @stock_target_id
FOR UPDATE;

UPDATE books
SET stock = stock - 1
WHERE id = @stock_target_id AND stock > 0;
SELECT ROW_COUNT() AS q5_updated_rows;

SELECT id, title, stock AS stock_after
FROM books
WHERE id = @stock_target_id;
COMMIT;

-- Q6 用唯一标记插入临时书，先确认再按主键和标记删除。
-- 预期确认 1 行、删除 1 行、标记剩余 0 行，正式图书仍为 8 本。
START TRANSACTION;
SET @temporary_title = CONCAT('lesson01_q6_', LOWER(HEX(RANDOM_BYTES(16))));
INSERT INTO books (title, author_id, price, stock)
VALUES (@temporary_title, (SELECT id FROM authors WHERE name = '顾青'), 1.00, 1);
SET @temporary_book_id = LAST_INSERT_ID();

SELECT id, title
FROM books
WHERE id = @temporary_book_id AND title = @temporary_title;

DELETE FROM books
WHERE id = @temporary_book_id AND title = @temporary_title;
SELECT ROW_COUNT() AS q6_deleted_rows;

SELECT COUNT(*) AS q6_temporary_remaining
FROM books
WHERE title = @temporary_title;
SELECT COUNT(*) AS q6_total_books FROM books;
COMMIT;
