# bigquery-dbt

BigQuery + dbt でデータパイプラインを構築する検証リポジトリです。

## 記事

[BigQuery + dbt でデータパイプラインを構築してみた【DuckDB + dbt との比較付き】](https://zenn.dev/toshiro3/articles/bigquery-dbt-pipeline)

## 構成

```
bigquery-dbt/
├── .gitignore
├── .python-version
├── pyproject.toml
├── README.md
└── bigquery_dbt/
    ├── dbt_project.yml
    ├── profiles.yml.example
    ├── models/
    │   ├── staging/
    │   │   ├── _sources.yml
    │   │   ├── _schema.yml
    │   │   ├── stg_users.sql
    │   │   └── stg_orders.sql
    │   └── mart/
    │       ├── _schema.yml
    │       ├── mart_user_orders.sql
    │       ├── mart_daily_access.sql
    │       └── mart_daily_access_incremental.sql
    └── seeds/
        └── daily_access_summary.csv
```

## セットアップ

### 前提

- Python 3.12
- uv
- GCP プロジェクト（BigQuery API 有効化済み）
- サービスアカウントキー（BigQuery データ編集者 + ジョブユーザー）

### 手順

```bash
# 依存パッケージのインストール
uv sync

# profiles.yml の設定
cp bigquery_dbt/profiles.yml.example ~/.dbt/profiles.yml
# ~/.dbt/profiles.yml を自分の環境に合わせて編集

# 接続確認
cd bigquery_dbt
uv run dbt debug

# seed データの投入
uv run dbt seed

# モデルの実行
uv run dbt run

# テストの実行
uv run dbt test
```

## 検証環境

| 項目 | バージョン / 値 |
|---|---|
| dbt-core | 1.11.3 |
| dbt-bigquery | 1.11.0 |
| Python | 3.12.12 |

## 関連リポジトリ

- [duckdb-s3-dbt](https://github.com/toshiro3/duckdb-s3-dbt) - DuckDB + S3 + dbt でローカルデータパイプライン構築
