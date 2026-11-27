USE lesson01_bookshop;

-- 仅在刚建好的空表执行一次。人物、书名和数据都是教学样例。
START TRANSACTION;

INSERT INTO authors (name, bio) VALUES
    ('林禾', '写城市生活与社区故事。'),
    ('周远', '写自然观察与旅行随笔。'),
    ('许宁', '写与地方记忆有关的小说。'),
    ('顾青', '写青少年科普读物。');

-- 在本批样例中，每个作者名只出现一次。使用查询到的 ID 建立引用。
INSERT INTO books (title, author_id, price, stock, published_at) VALUES
    ('河岸灯影', (SELECT id FROM authors WHERE name = '林禾'), 20.00, 6, '2023-04-15'),
    ('小城书信', (SELECT id FROM authors WHERE name = '林禾'), 32.00, 0, '2024-09-01'),
    ('四季观鸟笔记', (SELECT id FROM authors WHERE name = '周远'), 26.00, 7, '2024-03-10'),
    ('沿山而行', (SELECT id FROM authors WHERE name = '周远'), 40.00, 0, '2025-06-05'),
    ('旧巷春声', (SELECT id FROM authors WHERE name = '许宁'), 18.00, 4, '2022-08-20'),
    ('渡口档案', (SELECT id FROM authors WHERE name = '许宁'), 42.00, 3, '2025-10-12'),
    ('天文观测手记', (SELECT id FROM authors WHERE name = '顾青'), 40.00, 5, '2024-12-01'),
    ('微小世界', (SELECT id FROM authors WHERE name = '顾青'), 28.00, 2, NULL);

COMMIT;
