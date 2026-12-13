# todo-trilogy

同じToDoアプリを ① Servlet＋JDBC → ② Spring MVC（Bootなし）→ ③ Spring Boot の順に3回作り、
フレームワークが何を肩代わりしているかを比べる学習用リポジトリ。

## 構成

| パス | 内容 |
| --- | --- |
| spec/ | 共通仕様・schema.sql・受け入れテスト（3つで共用） |
| 01-servlet/ | ① Servlet + JDBC（war・外部Tomcat 11） |
| 02-spring-mvc/ | ② Spring MVC、Bootなし（war・外部Tomcat 11） |
| 03-spring-boot/ | ③ Spring Boot（実行可能jar・組み込みTomcat） |
| notes/ | 痛みログ・作業時間・比較表 |

## タグ

- v1-servlet / v2-spring / v3-boot：各Phaseの完了時点
