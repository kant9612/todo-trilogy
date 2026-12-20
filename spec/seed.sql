-- 受け入れテスト用のテストデータ
-- 13件：2ページ目に3件出る。期限なし3件、同じ期限が2件、DONEが3件

INSERT INTO task (title, description, due_date, priority, status)
VALUES ('年賀状を書く', '親戚と友人の分', '2026-12-25', 1, 'TODO'),
       ('大掃除の計画を立てる', NULL, '2026-12-26', 2, 'TODO'),
       ('Phase 0の仕様を書く', 'spec/README.md の未決事項を決める', '2026-12-23', 1, 'TODO'),
       ('docker-compose.ymlを作る', NULL, '2026-12-20', 1, 'DONE'),
       ('IntelliJの設定を見直す', NULL, '2026-12-20', 3, 'DONE'),
       ('Servletの仕様書を読む', 'ライフサイクルの章', '2026-12-28', 2, 'TODO'),
       ('JDBCのチュートリアルを読む', NULL, '2027-01-05', 2, 'TODO'),
       ('Tomcat 11をインストールする', NULL, '2026-12-21', 1, 'TODO'),
       ('初詣の場所を決める', NULL, '2026-12-31', 3, 'TODO'),
       ('買い物リストを作る', '年末年始の食材', '2026-12-29', 2, 'DONE'),
       ('Zennの記事ネタを考える', NULL, NULL, 3, 'TODO'),
       ('読みたい技術書を選ぶ', NULL, NULL, 2, 'TODO'),
       ('いつか試したいライブラリを調べる', NULL, NULL, 3, 'TODO');

-- 登録済みのタスクには CREATE の履歴を1件ずつ付ける
INSERT INTO task_history (task_id, action)
SELECT id, 'CREATE'
FROM task;
