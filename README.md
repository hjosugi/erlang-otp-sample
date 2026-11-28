# Erlang / OTP の入場ゲート

Rebar3 の OTP アプリで `gen_statem` と `supervisor` を起動します。ゲートは施錠中の通行を断り、解錠後は1人だけ通して自動的に施錠します。

## 起動

Nix の flakes を有効にした環境で、このディレクトリから実行します。初回はツールや依存パッケージをダウンロードします。

```sh
nix develop
task setup
task run
```

端末に `locked: denied`、`unlocked: {admitted,1}`、`next visitor: denied` と順に表示されます。`task shell` では `gate_server:unlock().` と `gate_server:enter().` を実行できます。Erlang シェルは `q().` で終了します。

## 動作確認

```sh
nix develop -c task test
```

上のコマンドは `task setup` の後で実行します。[状態遷移](src/gate_server.erl) · [監督ツリー](src/gate_sup.erl) · [EUnit テスト](test/gate_tests.erl) · [gen_statem 公式](https://www.erlang.org/doc/apps/stdlib/gen_statem.html)
