/*Q1*/
CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- /*今後はこのデータベースを使います*/
USE db_lesson_new;

-- /*Q2*/
ALTER TABLE people ADD department_id INT UNSIGNED NULL AFTER email;

/*Q3*/
INSERT INTO departments (name) VALUES 
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender) VALUES
('佐藤 健太', 'sato@example.com', 1, 28, 1),
('鈴木 一郎', 'suzuki@example.com', 1, 35, 1),
('高橋 美咲', 'takahashi@example.com', 1, 24, 2),
('田中 裕介', 'tanaka@example.com', 2, 31, 1),
('渡辺 杏奈', 'watanabe@example.com', 2, 26, 2),
('伊藤 翼', 'ito@example.com', 2, 29, 1),
('山本 桜', 'yamamoto@example.com', 2, 27, 2),
('中村 蓮', 'nakamura@example.com', 3, 40, 1),
('小林 葵', 'kobayashi@example.com', 4, 33, 2),
('加藤 拓海', 'kato@example.com', 5, 25, 1);

/*一回新しくしたためUSE db_lesson_new;テーブルがないから*/
CREATE TABLE IF NOT EXISTS reports (
    report_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    person_id INT UNSIGNED NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO reports (person_id, content) VALUES
(1, '本日は営業ルートの確認と、新規顧客へのアプローチを行いました。'),
(2, '既存クライアントへの定期訪問を行い、好感触を得られました。'),
(3, '営業資料の作成と、チーム内での進捗共有会を実施しました。'),
(4, '新機能の設計書の作成を進め、大枠を完成させることができました。'),
(5, 'プログラムのバグ修正を行い、テスト環境での動作を確認しました。'),
(6, 'フロントエンドの実装を進め、画面のレイアウトを調整しました。'),
(7, 'サーバーの移行計画についてミーティングを行い、議論しました。'),
(8, '月次の経費精算処理のチェックを行い、経理処理を完了しました。'),
(9, '来期の採用計画についての書類作成と、面接の調整を行いました。'),
(10, '社内PCのセットアップと、セキュリティソフトの更新をしました。');

/*Q4*/

mysql> SELECT * FROM people;

/*department_id が NULL になっている不完全なデータを「営業（1）」に更新する*/
UPDATE people SET department_id = 1 WHERE department_id IS NULL;

/*Q5*/
SELECT name, age 
FROM people 
WHERE gender = 1 
ORDER BY age DESC;

/*Q6*/
/*このSQL文は、fromのpeopleテーブルの中から、whereのdepartment_idというカラムの値が 1 であるレコード（データ）だけを絞り込み、それらのレコードの selectのname・email・age という3つのカラムのデータを取得して、最後に作成日時order byの（created_at カラム）が古い順に並べ替えて表示したい、という命令です。*/

/*Q7*/
SELECT name 
FROM people 
WHERE (age BETWEEN 20 AND 29 AND gender = 2)
   OR (age BETWEEN 40 AND 49 AND gender = 1);

/*Q8*/
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

/*Q9*/
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

/*Q10*/
SELECT p.name, d.name, r.content FROM people p JOIN departments d USING (department_id) JOIN reports r USING (person_id);

/*Q11*/
SELECT p.name FROM people p LEFT JOIN reports r USING (person_id) WHERE r.person_id IS NULL;

/*https://github.com/watanabe-oto/Git123/pull/4*/