# 完了報告: MoonBit 1.0 RC 移行

## 実装内容
- `moon.mod.json` を `moon fmt` で `moon.mod` に移行し、各 `moon.pkg` を新書式に整形
- 依存更新: `mizchi/x@0.8.1`, `ryota0624/moonbit_test_containers@0.0.6`。`moonbitlang/async` 依存は削除し `moonbitlang/core/async` を使用
- `http/default.mbt`: `mizchi/x@0.8.1` の `Client::write` / `Client::read_all` / `@data.Data::text` に追従し、エラーを `HttpError::NetworkError` に変換
- codegen テンプレート: リクエスト JSON 化を `@json.ToJson::to_json(request).stringify()` に、空 Map を `Map([])` に、`Array::new` 等の非推奨 API を置換。未使用の `moonbitlang/core/buffer` import を出力しない
- 全 10 API (`firestore`, `pubsub`, `cloudtasks`, `cloudscheduler`, `logging`, `cloudtrace`, `clouderrorreporting`, `monitoring`, `bigquery`, `storage`) を再生成
- e2e: `@http.HttpClient::request(self.inner, req)` のトレイト修飾呼び出しに変更、`supported_targets = "native"` を追加

## 技術的な決定事項
- `ryota0624/oauth2` はこのリポジトリで未使用のため追加しない
- 生成コードは直接編集せず、codegen 修正後に再生成

## 変更ファイル一覧
- 追加: `moon.mod`, 本ドキュメントと steering ドキュメント
- 削除: `moon.mod.json`
- 変更: 各 `moon.pkg`, `codegen/*`, `core/*`, `http/*`, `e2e/*`, `generated/*` (再生成), `AGENTS.md`, `README.mbt.md`

## テスト
- `moon check --target native` / `moon check --target js` / `--deny-warn`: 成功
- `moon test --target native` / `--target js` (codegen 13, core 9, http 4): 全件成功
- e2e firestore (3) / pubsub (1): test_containers v0.0.6 をローカルで `--expose` 付きにパッチした状態で成功
- e2e storage: Docker Hub の 429 で `fsouza/fake-gcs-server` を pull できず未実行

## 今後の課題・改善点
- [ ] `moonbit_test_containers` v0.0.6 は `docker run` に `--expose <port>` を付けなくなったため、
      EXPOSE のない `google/cloud-sdk:emulators` でポートが公開されず firestore/pubsub e2e が失敗する。上流の修正後に依存を更新する
- [ ] 再生成で storage (Discovery 文書を最新取得) と一部 proto API の公開メソッドが増減した
- [ ] storage e2e の再実行

## 参考資料
- `.github/workflows/generate.yml`
- MoonBit 1.0 RC 移行ガイド (moonbit-agent-guide skill)
