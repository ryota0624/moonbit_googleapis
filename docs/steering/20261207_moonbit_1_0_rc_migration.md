# Steering: MoonBit 1.0 RC 移行

## 目的・背景
最新 MoonBit (moonc v1.0.0-rc2) では legacy `moon.mod.json` が読めず、
依存 (`mizchi/x`, `moonbitlang/async`, `moonbit_test_containers`) も旧版のままでは解決できない。
トレイトメソッドの暗黙呼び出し (`x.to_json()` 等) もエラーになり、check/test が通らない。

## ゴール
- `moon check --target native` / `--target js` が通る
- `moon test --target native` (codegen/core/http) が通る、e2e は Docker が使える範囲で通す
- `generated/` は codegen 修正 + 再生成で更新する

## アプローチ
- `moon fmt` で `moon.mod` / `moon.pkg` へ移行
- 依存を `mizchi/x@0.8.1`, `ryota0624/moonbit_test_containers@0.0.7` へ更新し、
  `moonbitlang/async` は `moonbitlang/core/async` に置き換え
- 非昇格トレイトメソッドは `@json.ToJson::to_json(x)` などトレイト修飾呼び出しに変更
- codegen テンプレートを修正し、全 API を `.github/workflows/generate.yml` と同じ手順で再生成

## スコープ
- 含む: ビルド設定、http/core/codegen/e2e/sample の API 追従、generated の再生成
- 含まない: mooncakes への publish、生成クライアントの新機能追加

## 影響範囲
- `moon.mod`, 各 `moon.pkg`, `http/`, `core/`, `codegen/`, `e2e/`, `generated/`
