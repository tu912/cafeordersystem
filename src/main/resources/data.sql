-- =========================================
-- 第8章 オンラインカフェ注文システム
-- =========================================


-- 8.1 学習用初期データ

INSERT INTO training_status (
    id,
    message
)
VALUES (
    1,
    'オンラインカフェのDB初期化が完了しました'
);


-- 8.2 学習用ユーザー

INSERT INTO app_users (
    username,
    email,
    password_hash,
    role,
    enabled
)
VALUES (
    'testcustomer',
    'customer@example.invalid',
    'NOT_A_VALID_PASSWORD_HASH',
    'CUSTOMER',
    false
)
ON CONFLICT (username) DO NOTHING;


INSERT INTO app_users (
    username,
    email,
    password_hash,
    role,
    enabled
)
VALUES (
    'testadmin',
    'admin@example.invalid',
    'NOT_A_VALID_PASSWORD_HASH',
    'ADMIN',
    false
)
ON CONFLICT (username) DO NOTHING;
-- =========================================
-- 8.10 初期商品5件の画像パス
-- =========================================

UPDATE products
SET image_path =
    CASE name

        WHEN 'ブレンドコーヒー'
            THEN '/images/products/blend-coffee.jpeg'

        WHEN 'カフェラテ'
            THEN '/images/products/cafe-latte.jpeg'

        WHEN '紅茶'
            THEN '/images/products/tea.jpeg'

        WHEN 'チーズケーキ'
            THEN '/images/products/cheesecake.jpeg'

        WHEN 'チョコレートマフィン'
            THEN '/images/products/chocolate-muffin.jpeg'

        ELSE image_path

    END
WHERE name IN (
    'ブレンドコーヒー',
    'カフェラテ',
    '紅茶',
    'チーズケーキ',
    'チョコレートマフィン'
)
AND image_path IS NULL;