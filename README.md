[![Event Push Status](https://github.com/yasuhiroki/enjoy-github-actions/actions/workflows/event_push.yml/badge.svg)](https://github.com/yasuhiroki/enjoy-github-actions/actions)

# イベント実験用ワークフロー

GitHub Actions の最新仕様に合わせた 33 個のイベント実験用ワークフロー（`.github/workflows/event_*.yml`）を管理しています。
各ワークフローは `permissions: {}` を指定し、リポジトリのチェックアウトなしで共通の再利用可能ワークフロー（`.github/workflows/event_workflow_call.yml`）を呼び出します。

## 出力内容

- `$GITHUB_STEP_SUMMARY`: イベントメタデータのサマリー表（`event_name`, `event.action`, `workflow`, `workflow_ref`, `actor`, `ref`, `sha`, `run_id`）
- 環境変数（`env | sort`）
- イベントペイロード（`jq . "$GITHUB_EVENT_PATH"`）
- コンテキスト（`github`, `env`, `vars`, `job`, `steps`, `runner`, `strategy`, `matrix`, `needs`, `inputs`）

※ `secrets` は出力しません。また、サマリー上限（1 MiB）を避けるため、イベントペイロード全体はログにのみ出力します。

## 共通アクション

- `.github/actions/print_event/action.yml`: `using: composite` 形式の複合アクション（`shell: bash` を明示）。コンポジットアクション内で参照可能なコンテキスト（`github`, `env`, `job`, `steps`, `runner`, `inputs`）および `$GITHUB_STEP_SUMMARY`、環境変数、イベントペイロードを出力します。

## ワークフロー一覧（33 個）

### 標準イベント（`create_event_yml.sh` で生成 / 26 個）

- `branch_protection_rule`
- `check_run`
- `check_suite`
- `create`
- `delete`
- `deployment`
- `deployment_status`
- `discussion`
- `discussion_comment`
- `fork`
- `gollum`
- `issue_comment`
- `issues`
- `label`
- `merge_group`
- `milestone`
- `page_build`
- `public`
- `pull_request_review`
- `pull_request_review_comment`
- `push`
- `registry_package`
- `release`
- `repository_dispatch`
- `status`
- `watch`

### 個別管理イベント（トリガーオプション・`types` 指定あり / 7 個）

- `image_version`（`names: ['*']`, `versions: ['*']`）
- `pull_request`（全 21 種の `types` を明示）
- `pull_request_target`（全 21 種の `types` を明示、`permissions: {}` かつチェックアウトなし）
- `schedule`（`cron: '0 0 * * *'`）
- `workflow_call`（共通ランナー兼 `workflow_call` 実験用）
- `workflow_dispatch`（`string`, `boolean`, `choice`, `number`, `environment` の全入力型）
- `workflow_run`（`event push`, `event workflow_dispatch` の `requested` / `in_progress` / `completed`）

## 削除・非対応イベントについて

- `member`: GitHub Webhook のみで、GitHub Actions のワークフロートリガーとしては非対応のため削除
- `project`, `project_card`, `project_column`: Projects (classic) の廃止に伴い削除
- `pull_request_comment`: ワークフロートリガーとしては存在しないため、PR タイムラインコメントには `issue_comment` を使用

## 再生成方法

標準イベント（26 個）は `.github/event_base.yml` をテンプレートに以下で再生成できます（個別管理の 7 ファイルは上書きされません）。

```bash
bash create_event_yml.sh
```

# メモ

## 公式 Actions

https://github.com/actions

## 世の中の GitHub Actions の YAML を検索する

https://github.com/search?q=path%3A.github%2Fworkflows&type=Code

## ::add-path:: コマンド

※ 非推奨のコマンド
https://github.blog/changelog/2020-10-01-github-actions-deprecating-set-env-and-add-path-commands/

コマンドが反映されるのは以降のステップ.  
また PATH の先頭に追加される.

[同じrun内では反映されていない](https://github.com/yasuhiroki/enjoy-github-actions/commit/90e86550ce93058731e029b1a4e8bf5c374bbc19/checks?check_suite_id=253494226)  
[別のstepには反映されている](https://github.com/yasuhiroki/enjoy-github-actions/commit/ad23f90f2d4969e7e72ae14ab1869d35ccf8e8e0/checks?check_suite_id=253504963)

## ::debug:: コマンド

[Secrets](https://github.com/yasuhiroki/enjoy-github-actions/settings/secrets) で `ACTIONS_STEP_DEBUG` を true にすると↓のようなデバッグログが出力される.

![image](https://user-images.githubusercontent.com/3108110/66326748-817d8880-e964-11e9-8ff2-1243f7a178ca.png)

`::debug::` コマンドはこのログに追記するためのコマンド.  
`env` に `ACTIONS_STEP_DEBUG: true` と書いても意味がないことに注意.

## GitHub pages

Public Repository では GitHub Actions の `GITHUB_TOKEN` によって GitHub pages を更新することはできない.

> https://twitter.com/piris314/status/1193758293149155328
