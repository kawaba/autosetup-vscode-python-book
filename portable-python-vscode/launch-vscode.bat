@echo off
REM ============================================================
REM Portable VS Code 起動スクリプト
REM ============================================================

REM Python環境のパスを設定
set PYTHON_PATH=%~dp0python
set PATH=%PYTHON_PATH%;%PYTHON_PATH%\Scripts;%PATH%

REM VS Code用のPythonインタプリタパスを設定（settings.jsonで参照される）
set PORTABLE_PYTHON_PATH=%PYTHON_PATH%\python.exe

REM 文字エンコーディング設定
set PYTHONIOENCODING=utf-8

REM SPD エディタ（拡張機能 kawaba.spd-editor）だけを裏で最新にする。新しい版は次の起動から使われる
REM   config\settings.json で拡張機能の自動更新は止めているので、SPD エディタだけここで更新する
REM   --force は新しい版があるときだけ入れ直す（最新なら何もしない）。オフラインのときは失敗するだけ
REM   code.cmd ではなく Code.exe を直接使うのは、code.cmd だと更新が終わるまでこの黒い画面が閉じないため
REM   （VS Code の中の配置が変わって cli.js が見つからないときは、code.cmd を最小化して使う）
set SPD_EXT=kawaba.spd-editor
if not exist "%~dp0vscode\resources\app\out\cli.js" goto spd_update_cmd
set ELECTRON_RUN_AS_NODE=1
start "" /b "%~dp0vscode\Code.exe" "%~dp0vscode\resources\app\out\cli.js" --install-extension %SPD_EXT% --force >nul 2>&1
set ELECTRON_RUN_AS_NODE=
goto spd_update_done
:spd_update_cmd
if exist "%~dp0vscode\bin\code.cmd" start "" /min "%~dp0vscode\bin\code.cmd" --install-extension %SPD_EXT% --force
:spd_update_done

REM VS Codeを起動
start "" "%~dp0vscode\Code.exe" --locale=ja --disable-workspace-trust "%~dp0workspace"