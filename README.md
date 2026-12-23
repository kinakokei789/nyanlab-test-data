# NyanLab CSV / SQL test data

CSV import edge cases for developers. All values are synthetic; no real customer or production data is included.

## 日本語

- `csv-edges.csv`: 先頭ゼロ、16桁の識別子、NULLと空文字、引用符内のカンマを含む合成3行。
- `check.sql`: PostgreSQLのCSV取り込み結果を確認するスクリプト。

PostgreSQL 14とpsqlが利用できる**検証専用のローカルDB**で、リポジトリのルートから実行します。

```sh
psql -X -v ON_ERROR_STOP=1 -d YOUR_LOCAL_TEST_DB -f check.sql
```

`YOUR_LOCAL_TEST_DB` は作成済みの検証用DB名に置き換えてください。スクリプトは一時テーブルのみを作成し、最後にROLLBACKします。期待する結果は以下の3行とPASSです。

| item_code | external_id | note_value |
| --- | --- | --- |
| 000123 | 9007199254740993 | NULL |
| 000124 | 1234567890123456 | EMPTY |
| 000125 | 1234567890123457 | a,b |

CSVの構造確認には [NyanLab CSV取り込み前チェック](https://tools.nyanlab.link/ja/csv-import-checker) も利用できます。

## English

Run the command above from the repository root against a disposable local PostgreSQL database. The script uses a temporary table and rolls back, asserting that leading zeros, long identifiers, null values, empty strings and quoted commas survive import. Tested on PostgreSQL 14.25.

For a browser-based CSV structure check, see [NyanLab CSV Import Checker](https://tools.nyanlab.link/en/csv-import-checker). PostgreSQL itself determines NULL handling according to the COPY settings.

Reference: [PostgreSQL 14 COPY](https://www.postgresql.org/docs/14/sql-copy.html).
