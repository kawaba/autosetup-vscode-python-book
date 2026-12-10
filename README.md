# SPD Starter Kit for Visual Studio Code（Python）

**Python の授業で使う「SPD Ready」な VS Code を、スクリプトでまとめてポータブルにセットアップする学習ツールです。**

- 無償・MIT ライセンス
- 対応言語：Python
- 対応 OS：Windows（64 ビット）。Mac 版は [SPD Starter Kit for Visual Studio Code（Python・Mac 版）](https://github.com/kawaba/autosetup-vscode-python-book-mac) を見てください。

IDE（VS Code）と Python に加えて、SPD を書くための **SPD エディタ** と、SPD からソースコードを生成するための **コード生成ルール** を一度にセットアップします。学生の PC に配れば、全員が同じ環境で「SPD を書く → AI にコードを生成させる → 実行する」まで進められます。

書籍『わかりやすいPython』の読者向けの環境としても使えます。

> C の授業には SPD Starter Kit for Visual Studio Code（C）、Java SE・Spring Boot の授業には SPD Starter Kit for Eclipse があります（「[関連リンク](#関連リンク)」を参照）。

**2026-12版** ｜ 最新版は https://github.com/kawaba/autosetup-vscode-python-book で確認してください。

---

## 特徴

### 1. ポータブルな Python 開発環境を自動で構築

スクリプトを実行するだけで、10～15 分ほどで次のものがセットアップされます。インストールせずに使え、フォルダごとコピーして持ち運べます。**仮想環境も必要ありません**。スクリプトで必要なだけ環境を作れて、いくつ作っても互いに影響しないからです。

- Python 3.13（Embeddable 版）と、よく使うライブラリ（numpy、pandas、matplotlib、Flask、pygame など）
- VS Code（Portable 版）と、Python・Jupyter・Markdown の拡張機能
- Jupyter Notebook（小さなコードを試すのに便利です）
- GitHub Copilot

### 2. SPD を書ける環境がそろう

- **SPD エディタ** の VS Code 拡張機能をインストールします。VS Code の中で SPD を作成・編集できます。
- SPD 表示用のフォント **PlemolJP HS** をインストールします。同梱のワークスペースは、起動したときからこのフォントでソースコードを表示します。

### 3. SPD からソースコードへの変換ルールを同梱

ワークスペースの `.github` フォルダに、SPD からソースコードを生成するためのルールとスキルが入っています。

- **GitHub Copilot**：ルールが置いてあるので、設定しなくてもすぐ使えます。
- **Claude・Gemini**：スキルのファイルを登録すれば使えます。

SPD からコードを生成するスキルのほかに、要件定義から仕様書とコードを生成するスキルもあります。ルールは [SPD2Code](https://github.com/kawaba/SPD2Code) で公開しているものと同じです。

---

## SPD とは

SPD（構造化プログラム設計図）は、処理の流れを木の形で表す設計図です。SPD を書いてから AI にソースコードを生成させることで、学生はコードの書き方よりも先に「何をどの順番で処理するか」を考えるようになります。

- [SPD と SPD エディタの解説](https://k-webs.jp/spd/documents/spd-guide.html)
- [SPD エディタの基本的な操作方法](https://k-webs.jp/spd/documents/howto-spdeditor.html)
- [Python 用の SPD の書き方](https://kawaba.github.io/SPD2Code/docs/html/Python%E7%94%A8%E3%81%AESPD%E3%81%AE%E6%9B%B8%E3%81%8D%E6%96%B9.html)（入門書）

---

## クイックスタート

セットアップにはインターネット接続が必要です。

1. このリポジトリをダウンロードし、展開します。
   - [GitHub を開く](https://github.com/kawaba/autosetup-vscode-python-book)
   - [zip 形式でダウンロードする](https://github.com/kawaba/autosetup-vscode-python-book/archive/refs/heads/main.zip)
2. 展開したフォルダの中の **`portable-python-vscode`** フォルダを、Python 環境を置きたいドライブの直下にコピーします（**ローカルドライブ推奨**）。
3. コピー先の `portable-python-vscode` フォルダの **`setup.bat`** をダブルクリックします。  
   10～15 分ほどで自動的に完了します。
4. **`launch-vscode.bat`** をダブルクリックして VS Code を起動します。

初回起動後の設定（Python インタープリタの選択、Copilot の準備）は「[使い方](#使い方)」を見てください。

> `setup.bat` がグループポリシーのためにスクリプトを実行できないと表示して止まる場合は、「[実行ポリシーが制限されている PC で使う](#実行ポリシーが制限されている-pc-で使う)」を見てください。

---

## セットアップされるもの

| 種類 | 内容 |
|---|---|
| 言語 | Python 3.13.13（Embeddable 版）と主要なライブラリ（一覧は下記） |
| IDE | Visual Studio Code（Portable 版。最新の安定版） |
| AI | GitHub Copilot、GitHub Copilot Chat |
| SPD | SPD エディタ（VS Code 拡張機能） |
| フォント | PlemolJP HS（SPD 表示用） |
| 設定 | 日本語化、エディタのフォント、Python インタープリタのパスなど |

### セットアップ前のファイル構成

```
./portable-python-vscode
  ├─config
  │    ├─cleanExtentions.txt 　　VScode拡張機能のリスト
  │    └─settings.json	　ダミー用
  ├─workspace
  │    ├─.github 　SPD からコードを生成するためのルールとスキル
  │    ├─.vscode
  │    │      ├─locale.json	　　　日本語モードの指定
  │    │      ├─settings.json		VS Code の設定
  │    │      ├─extensions.json 　推奨する拡張機能（ただし、未使用）
  │    │      └─launch.json 　　　デバック実行の設定
  │    └─sample
  │          ├─sample.ipynb　サンプルのJupyter Notebookファイル
  │          └─sample.py	　　サンプルのPythonソースコード
  ├─launch-vscode.bat	　VScode起動用バッチファイル
  ├─setup.bat	　　セットアップ実行用バッチファイル
  └─setup.ps1	　　セットアップスクリプト（本体）
```

### セットアップ後のファイル構成

セットアップ用のファイルは削除されてなくなります。起動用のバッチファイルは **launch-vscode.bat** です。

```
./portable-python-vscode
  ├─python
  ├─vscode
  ├─workspace
  │    ├─.github SPD からコードを生成するためのルールとスキル
  │    └─sample
  │          ├─sample.ipynb　サンプルのJupyter Notebookファイル
  │          └─sample.py	　　サンプルのPythonソースコード
  ├─ launch-vscode.bat			VScode起動用バッチファイル
  └─ setup-log.txt			   セットアップログ
```

（注）.vscode フォルダは workspace 内に残っていますが、VS Code 上では表示されないので、上図では表記を省略しています。

### VS Code 拡張機能

VS Code の拡張機能はミニマムなセットです。開発する分野に応じて、VS Code のメニューから必要な拡張機能を追加してください。

| 分類 | 拡張機能名 | 説明 |
|---|---|---|
| Python 開発 | Python | Python 言語サポート |
| | Pylance | Python 言語サーバー（高速・高機能） |
| | Python Debugger | Python デバッガー |
| | Python Environments Manager | Python 環境管理ツール |
| | Black Formatter | Black によるコード自動整形 |
| AI 支援 | GitHub Copilot | AI コード補完（VS Code に含まれる） |
| | GitHub Copilot Chat | AI チャット機能（VS Code に含まれる） |
| Jupyter | Jupyter | Jupyter Notebook サポート |
| | Jupyter Keymap | Jupyter キーバインド |
| | Jupyter Cell Tags | セルタグ管理 |
| | Jupyter Slide Show | スライドショー機能 |
| Markdown | Markdown All in One | Markdown 編集支援（プレビュー・ショートカット等） |
| | Markdown Table Editor | Markdown テーブルの視覚的編集 |
| SPD | SPD Editor | SPD（構造化プログラム設計図）を方眼の画面で描いて編集する（.spd ファイル） |
| その他 | Prettier | コード整形ツール |
| | Japanese Language Pack | 日本語言語パック |

### Python ライブラリ

Python ライブラリは多くの分野を網羅しています。

<details>
<summary>インストールされる Python ライブラリの一覧（クリックで開く）</summary>

#### 1. 開発基盤ツール

| ライブラリ名 | 説明 |
|---|---|
| pip | 最新版 |
| wheel | パッケージビルドツール |
| build | パッケージビルドフロントエンド |

#### 2. コード品質・開発支援

| ライブラリ名 | 説明 |
|---|---|
| black | コード整形ツール |
| pylint | 静的解析ツール |
| flake8 | コード品質チェック |
| autopep8 | PEP8準拠の自動整形 |
| isort | import文の自動整理 |
| mypy | 型チェックツール |

#### 3. ユーティリティ

| ライブラリ名 | 説明 |
|---|---|
| requests | HTTP通信ライブラリ |
| python-dotenv | 環境変数管理 |
| tqdm | プログレスバー表示 |
| colorama | ターミナルの色付け |

#### 4. 数値計算・データ分析・可視化

| ライブラリ名 | 説明 |
|---|---|
| numpy | 数値計算の基盤 |
| pandas | データ分析 |
| matplotlib | グラフ描画 |
| scipy | 科学技術計算 |
| seaborn | 統計データ可視化 |

#### 5. Web開発

| ライブラリ名 | 説明 |
|---|---|
| flask | Webフレームワーク(軽量) |
| requests | HTTP通信・API連携|
| fastapi | モダンなAPIフレームワーク |
| uvicorn | ASGIサーバー(FastAPI用) |
| beautifulsoup4 | HTMLパーサー(スクレイピング) |
| lxml | XML/HTMLパーサー |

#### 6. ファイル処理

| ライブラリ名 | 説明 |
|---|---|
| openpyxl | Excel読み書き |
| pillow | 画像処理 |
| pyyaml | YAML読み書き |
| xlsxwriter | Excel高度な出力 |
| plotly | インタラクティブなグラフ |

#### 7. テスト・モックデータ

| ライブラリ名 | 説明 |
|---|---|
| pytest | テストフレームワーク |
| faker | ダミーデータ生成 |

#### 8. Jupyter環境

| ライブラリ名 | 説明 |
|---|---|
| notebook | Jupyter Notebook |
| jupyterlab | JupyterLab |
| ipykernel | IPythonカーネル |
| ipywidgets | インタラクティブウィジェット |
| jupyterlab-lsp | Jupyter用LSP |
| python-lsp-server | Pythonの言語サーバー |

#### 9. Webアプリケーション

| ライブラリ名 | 説明 |
|---|---|
| streamlit | データアプリ開発フレームワーク |

#### 10. デバッグ

| ライブラリ名 | 説明 |
|---|---|
| debugpy | Python デバッガー(VS Code用) |

#### 11. ゲーム開発

| ライブラリ名 | 説明 |
|---|---|
| pygame | 2Dゲーム開発 |
| arcade | 初心者向けゲームライブラリ |
| pyglet | OpenGLベースのゲーム開発 |

#### 12. 機械学習・統計

| ライブラリ名 | 説明 |
|---|---|
| scikit-learn | 機械学習ライブラリ |
| statsmodels | 統計モデリング |

#### 13. データベース

| ライブラリ名 | 説明 |
|---|---|
| sqlalchemy | ORM(データベース抽象化) |
| psycopg2-binary | PostgreSQL接続ドライバ |

#### 14. API開発強化

| ライブラリ名 | 説明 |
|---|---|
| pydantic | データバリデーション |
| httpx | 非同期HTTPクライアント |

#### 15. 日本語処理

| ライブラリ名 | 説明 |
|---|---|
| janome | 日本語形態素解析 |

#### 16. ターミナル出力

| ライブラリ名 | 説明 |
|---|---|
| rich | リッチなターミナル出力 |

#### 17. カスタムライブラリ

| ライブラリ名 | 説明 |
|---|---|
| tkxlib | 学習用のツール(カスタム) |

</details>

---

## 使い方

### (1) launch-vscode.bat で起動する

**launch-vscode.bat**（または「[起動用アイコンの作成](#起動用アイコンの作成)」で作ったアイコン）をダブルクリックして起動します。launch-vscode.bat は、起動時に .vscode/settings.json 等を読み取って反映するので、必ずこれを使って起動してください。

最初の起動では、GitHub Copilot にサインインする画面が表示されますが、後で行うことにして、右上の×印をクリックして閉じます。

![右上の×印をクリック](img/sign-in.png)

<br>ここで、拡張機能がロードされるタイミングが遅れて、英語モードの表示になる場合があります。

<img src="https://k-webs.jp/python/images/english-mode.png" width="900">

<br>英語モードで表示された場合は、一度終了し、もう一度起動し直すと日本語モードで起動します。

<img src="https://k-webs.jp/python/images/japanese-mode.png" width="900">

### (2) VS Code に Python インタープリタを認識させる

【注意】すでに Python がインストールされている場合は、あらかじめ削除しておいてください。
<br>　　　　削除しないとインストール済みの Python インタープリタが自動的に使われます。

①sample フォルダの中の **sample.py** を開きます
<br>②すると、右下に Python を選択するウィンドウが開くので、［Python インタープリタの選択］のボタンをクリックします<br>

<img src="https://k-webs.jp/python/images/select-interpreter.png" width="900">

<br>ダイアログが開くので［インタープリターパスを入力］をクリックします。

<img src="https://k-webs.jp/python/images/enter-path.png" width="900">

<br>入力欄の下の［検索］をクリックして python.exe を探します。

<img src="https://k-webs.jp/python/images/find-path.png" width="900">

<br>表示されるファイルダイアログで、portable-python-vscode/python/ にある python.exe を選択して、
<br>［インタープリターの選択］ボタンを押します。

<img src="https://k-webs.jp/python/images/select-python.png" width="600">

<br>VS Code に戻るので、［Python インタープリターの選択］ダイアログを閉じます。
<br>下端の青いバーに［Python 3.13.13］のように Python インタプリターの表示があることを確認してください。

<img src="https://k-webs.jp/python/images/close-dialog.png" width="900">

<br>以上で Python が使えるようになったので、これ以降は自由にコードを書いて実行できます。
<br>なお、sample.ipynb ファイルは、Jupyter Notebook のファイルです。開いて確認してください。

<img src="https://k-webs.jp/python/images/jupyter.png" width="900">

### (3) GitHub Copilot を使えるようにする

次は、AI エージェントを使えるようにしましょう。
<br>**GitHub 設定ガイド** を見て、GitHub のアカウントを作成し、Copilot を使えるようにしてください。

- [GitHub Copilot 設定ガイド（学生・教師用）](<GitHub Copilot 設定ガイド（学生・教師用）.md>)
- [GitHub Copilot 設定ガイド（一般向け）](<GitHub Copilot 設定ガイド（一般向け）.md>)

![GitHub設定ガイド](img/github-guide.png)

### (4) SPD を書く

拡張子が `.spd` のファイルを作って開くと、SPD エディタで SPD を作成・編集できます。操作方法は「[SPD エディタの基本的な操作方法](https://k-webs.jp/spd/documents/howto-spdeditor.html)」を見てください。

#### SPD エディタの自動更新

SPD エディタは、**launch-vscode.bat**（またはそのアイコン）で起動するたびに、新しい版が出ていないかを裏で確かめ、出ていれば更新します。

- 更新は VS Code の起動を待たせずに行うので、新しい版は**次の起動から**使われます。
- インターネットにつながっていないときは、更新しないだけで、今の版のまま使えます。
- 授業の環境がそろうように、VS Code 本体とほかの拡張機能は自動では更新しません（SPD エディタだけを更新します）。
- この仕組みは 2026 年 12 月に加えました。それより前にセットアップした PC は、**launch-vscode.bat** をこのリポジトリの新しいものに差し替えると使えます（セットアップをやり直す必要はありません）。

---

## SPD からコードを生成する

### `.github` フォルダの中身

VS Code では、**ワークスペースの直下**（`workspace/.github`）に置いたルールが、ワークスペース全体で有効になります。同梱のワークスペースには最初から置いてあります。

| ファイル・フォルダ | 対象の AI | 内容 |
|---|---|---|
| `copilot-instructions.md` | GitHub Copilot | コード生成ルール（置いてあるだけで有効） |
| `Claude-skill/spd-to-python-generator.zip` | Claude | SPD からコードを生成するスキル（zip のまま登録） |
| `Claude-skill/requirements-to-python-generator.zip` | Claude | 要件定義から仕様書とコードを生成するスキル（zip のまま登録） |
| `Gemini-skill/spd-to-python-generator/` | Gemini | SPD からコードを生成するスキル |
| `Gemini-skill/requirements-to-python-generator/` | Gemini | 要件定義から仕様書とコードを生成するスキル |

### AI ごとの使い方

- **GitHub Copilot**：VS Code で Copilot にサインインし、SPD を指定して、コードの生成を頼みます。
- **Claude**：スキルを claude.ai に登録してから使います。→ [HowToClaude（Python）](https://kawaba.github.io/SPD2Code/Python/Claude-skill/HowToClaude.html)
- **Gemini**：スキルを Gemini に登録してから使います。→ [HowToGemini（Python）](https://kawaba.github.io/SPD2Code/Python/Gemini-skill/HowToGemini.html)

Claude SKILL は claude.ai（ウェブ版）で使います。無料プランでも使えますが、設定の「機能」で「ファイルの作成と編集」をオンにしてください。

### ルールの更新

同梱のルールは [SPD2Code](https://github.com/kawaba/SPD2Code) と同期しています。新しいルールが公開されたら、SPD2Code から最新のファイルを取得して `workspace/.github` を置き換えてください。

---

## 補足

### 起動用アイコンの作成

バッチファイルから起動するのが面倒な場合は、次の手順で起動用アイコンを作るといいでしょう。

1. エクスプローラーで、launch-vscode.bat を右ボタンでクリックします。
2. ［その他のオプションを確認］⇒［ショートカットの作成］を選びます。
3. 作成されたショートカットを右ボタンでクリックし［プロパティ］をクリックします。
4. プロパティダイアログが開くので、下の方にある［アイコンの変更］ボタンを押します。
5. アイコンの変更ダイアログが開くので［参照］ボタンを押します。
6. portable-python-vscode フォルダの vscode フォルダの中にある［Code.exe］をクリックして［開く］ボタンを押します。
7. ［OK］ボタンを押してプロパティダイアログに戻ります
8. ［OK］ボタンを押します
9. エクスプローラーに戻ります。
10. ショートカットアイコンが VS Code アイコンに変わっています。
11. ショートカットアイコンをデスクトップにドラッグして離します。

### 実行ポリシーが制限されている PC で使う

　setup.bat は、PowerShell の実行ポリシーをそのときだけ「Bypass」にして setup.ps1 を実行するので、通常の PC ではそのまま動きます。
しかし、学校や会社の PC などで、**グループポリシーによって実行ポリシーが決められている** 場合は、この「Bypass」の指定が無視されます。

- **RemoteSigned に決められている場合**：そのまま実行できます。<br>
  zip から展開したファイルには「インターネットから取得した」印が付いていて、RemoteSigned ではこの印がある署名のないスクリプトは実行できません。setup.bat は、実行の前に Unblock-File でこの印を外すので、問題なく実行できます。<br>
  （注）setup.bat を使わずに setup.ps1 を直接実行すると、「デジタル署名されていません」というエラーになります。その場合は、PowerShell で`Unblock-File -Path .\setup.ps1`を実行してから、setup.ps1 を実行してください。
- **Restricted または AllSigned に決められている場合**：setup.ps1 を実行できません。<br>
  このとき setup.bat は、次のようなメッセージを表示して終了します。

```
[エラー] この PC では、グループポリシーによって PowerShell スクリプトの実行が制限されています。
        有効な実行ポリシー: AllSigned
```

現在の実行ポリシーは、PowerShell で次のコマンドを実行すると確認できます。MachinePolicy か UserPolicy に値が入っていれば、グループポリシーで決められています。

```powershell
Get-ExecutionPolicy -List
```

この場合は、次のどちらかの方法で対処してください。

#### 方法1：別の PC でセットアップしたフォルダをコピーする（おすすめ）

　この環境はポータブルなので、セットアップ済みのフォルダを持っていけば、そのまま使えます。

1) 制限のない別の PC（自宅の PC など）で、setup.bat を実行してセットアップします。USB メモリ上でセットアップしてもかまいません。
2) できあがった portable-python-vscode フォルダを、フォルダごと制限のある PC にコピーします（USB メモリのまま使ってもかまいません）。
3) 制限のある PC では、**launch-vscode.bat** で起動します。<br>
   launch-vscode.bat は PowerShell スクリプトを使わないので、実行ポリシーの影響を受けません。

（注1）フォルダの場所やドライブ文字が変わっても、VS Code と Python はそのまま使えます。ただし、python\Scripts 内のコマンド（black.exe、jupyter.exe など）は、セットアップした場所のパスを覚えているため、場所が変わると直接実行できないことがあります。その場合は、`python -m black`のように`python -m`を付けて実行してください。<br>
（注2）AppLocker などでアプリの実行そのものが制限されている PC では、Code.exe や python.exe が起動できないことがあります。これは実行ポリシーとは別の制限なので、PC の管理者に相談してください。<br>
（注3）VS Code のターミナルで、`python`や`pip`などのコマンドを実行するのは問題ありません。.ps1 ファイル（仮想環境の Activate.ps1 など）を実行しようとしたときだけ制限を受けます。<br>
（注4）SPD 表示用のフォント PlemolJP HS は、setup.bat を実行した PC のユーザーにインストールされます。フォルダをコピーした先の PC では、[PlemolJP のリリースページ](https://github.com/yuru7/PlemolJP/releases) から PlemolJP_HS の zip をダウンロードし、PlemolJPHS-Regular.ttf と PlemolJPHS-Bold.ttf をインストールしてください。フォントがなくても、SPD エディタの画面は正しく表示されます。

#### 方法2：PC の管理者に依頼する

　PC の管理者に、実行ポリシーを RemoteSigned にしてもらうか、代わりに setup.bat を実行してもらうよう依頼してください。

（注）実行ポリシーを回避して実行する方法もありますが、グループポリシーは管理者が意図して設定しているものなので、おすすめしません。

### 画面のテーマの変更

　画面のテーマ色は **Light＋** です。デフォルトの **Dark＋** にするには次のようにします。

1. VS Code の 左の下端にある歯車（⚙）アイコンをクリック
2. 「テーマの選択（Color Theme）」 をクリック
3. テーマ一覧が表示される
4. 「Default Dark+」 を選ぶ

### スクリプトのカスタマイズ

　スクリプトのカスタマイズは比較的簡単です。違うバージョンの Python をインストールしたりできます。VS Code の拡張機能や Python のライブラリも追加や削除できます。
自分で変更する時は、Claude Code などの AI に指示・相談して変更させるといいでしょう。手動での変更は間違いの元です。

#### 異なるバージョンの Python に変更する

　例えば、3.14.0 に変える時は、setup.ps1 ファイルのバージョン番号に関係する部分を変更します。青い背景部分を 3.14.0、または 314 に変更するといいでしょう。https://www.python.org/ftp/python をウェブでのぞいてみると、いろいろなバージョンの詳細がわかります。

　ただ、Python のバージョンが新しすぎると、VS Code やその拡張機能が対応していないこともあるので、新しければいいというものではありません。慎重に決定してください。

![16.png](https://qiita-image-store.s3.ap-northeast-1.amazonaws.com/0/60058/621192a8-a0e0-454d-b8b0-9fbb42907994.png)

#### VS Code の拡張機能

　VS Code 本体は毎月バージョンアップされるので、スクリプトでは最新安定版をダウンロードする設定にしています。変更するのは拡張機能です。config/cleanExtentions.txt に、セットアップする拡張機能のリストがあります。内容は次の通りです。

config/cleanExtentions.txt
```
esbenp.prettier-vscode
github.codespaces
github.remotehub
github.vscode-github-actions
ms-ceintl.vscode-language-pack-ja
ms-python.debugpy
ms-python.python
ms-python.vscode-pylance
ms-python.vscode-python-envs
ms-python.black-formatter
ms-toolsai.jupyter
ms-toolsai.jupyter-keymap
ms-toolsai.jupyter-renderers
ms-toolsai.vscode-jupyter-cell-tags
ms-toolsai.vscode-jupyter-slideshow
ms-vscode.remote-repositories
yzhang.markdown-all-in-one
octop162.markdown-table-editor
kawaba.spd-editor
```

この内容を変更すればセットアップする拡張機能を変更できます。
拡張機能の名前は、一度手動でセットアップした後、vscode フォルダのある場所で、次のコマンドを実行するとわかります。

```
.\vscode\bin\code.cmd --list-extensions
```

これで名前を調べて、cleanExtentions.txt に追加するなどしてください。

#### Python ライブラリの編集

　スクリプトの「3. Pythonライブラリのインストール」以降に、インストールする項目が並んでいます。

```
# pipのアップグレード
Write-Host "  pip をアップグレード中..."
& ".\python\python.exe" -m pip install --upgrade pip

# wheelのインストール
Write-Host "  wheel をインストール中..."
& ".\python\python.exe" -m pip install wheel

# コード整形・静的解析ツール
Write-Host "  [1/17] コード整形・解析ツールをインストール中..."
& ".\python\python.exe" -m pip install black pylint flake8 autopep8 isort mypy

# ユーティリティ系
Write-Host "  [2/17] ユーティリティをインストール中..."
& ".\python\python.exe" -m pip install requests python-dotenv tqdm colorama

--- 以下省略 ---
```

この例にならって、追加したいライブラリを記述してください。

　インストール後の追加などは、VS Code で、［表示］メニューから［ターミナル］を開くと、pip コマンドでライブラリの追加や削除ができます。
ただし、**python -m pip ～** のように、python 経由で実行してください。pip は、環境を生成した時の Python のパスを記憶しているので、環境を移動している場合は、pip 単体で起動すると動作しないからです。

次は pip list を実行してみた例です。

![15.png](https://qiita-image-store.s3.ap-northeast-1.amazonaws.com/0/60058/c924eb18-f0ab-46d9-b89b-4ee79fd4864c.png)

---

## 関連リンク

| リポジトリ・資料 | 内容 |
|---|---|
| [SPD2Code](https://github.com/kawaba/SPD2Code) | SPD からソースコードを生成するルールとスキル（全言語） |
| [SPD エディタ](https://github.com/kawaba/spd-editor) | SPD を作成するエディタ（HTML/JavaScript 製） |
| [SPD Editor for VS Code](https://github.com/kawaba/vscode-spd-extension) | SPD エディタの VS Code 用拡張機能（このキットでインストールされます） |
| [SPD Editor for Eclipse](https://github.com/kawaba/eclipse-spd-plugin) | SPD エディタの Eclipse 用プラグイン |
| [SPD Starter Kit for Visual Studio Code（Python・Mac 版）](https://github.com/kawaba/autosetup-vscode-python-book-mac) | このキットの Mac 版 |
| [SPD Starter Kit for Visual Studio Code（C）](https://github.com/kawaba/portable-c-vscode) | C 用の姉妹版 |
| [SPD Starter Kit for Eclipse](https://github.com/kawaba/auto-setup-eclipse) | Java SE・Spring Boot 用の姉妹版 |

---

## ライセンス

[MIT License](LICENSE.md)

---

## 更新履歴

#### 2026-12-05
名前を「SPD Starter Kit for Visual Studio Code（Python）」に変えて、README を書き直しました。
SPD 表示用のフォント PlemolJP HS をインストールし、エディタのフォントに使うようにしました。
ライセンスを MIT License に変更しました。

#### 2026-10-04
グループポリシーで実行ポリシーが制限されているPCでは、setup.batが原因と対策を表示して終了するようにしました。
あわせて、「実行ポリシーが制限されている PC で使う」を追加しました。

#### 2026-08-31
拡張インストールからcopilot関連を削除しました（VS Codeに含まれるようになったため）。
インストールログが残るようにしました。エラー発生時はエラーログも出力されます。

#### 2026-05-20
READMEを更新しました。同時に、GitHubセットアップガイドを追加しました。

#### 2026-04-18
Pythonのバージョンを3.13に変更しました。
また、拡張機能にMarkdown関連を追加しました。

#### 2025-12-27
tcl/tkはポータブル版のPythonからは削除されていて使えないようになっています。
そこで、非ポータブル版のpythonからtcl/tkの関連コードをコピーすることにより使えるようにしました。
