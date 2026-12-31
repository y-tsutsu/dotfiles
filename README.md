<div align="center">

# 🛠️ dotfiles

**WSL · Debian · Windows**

開発環境のセットアップスクリプトと，日々使うツールの設定ファイル．

</div>

---

## 🧰 Tools

| | Tools |
| --- | --- |
| Shell | zsh · Oh My Zsh · Starship · tmux |
| Navigation | ghq · peco · yazi |
| Git | lazygit · tig · diff-so-fancy |
| Editor | VS Code · Emacs · Vim |
| Development | Python · Go · Rust · Node.js · .NET · Qt · Docker |
| Windows | Windows Terminal · cmder · Keypirinha |

## 🚀 Getting started

主な利用環境は WSL 上の Debian．Debian のデスクトップ環境や Windows 向けの設定もまとめている．

### WSL / Debian

新規環境で，リポジトリのルートから環境に合ったスクリプトを実行する．

```bash
# WSL
./install_wsl.sh

# Debian desktop / VMware
./install.sh
```

ツールのインストール後，設定ファイルのシンボリックリンクを配置する．

```bash
./setup.sh
```

### Windows

`windows/` 以下にツールごとの設定ファイルと導入用バッチを配置．必要なものを個別に使う．
VS Code の設定・拡張機能の導入スクリプトは `vscode/` にまとめている．

## 📂 Layout

```text
.
├── install_wsl.sh      # WSL 向けセットアップ
├── install.sh          # Debian / VMware 向けセットアップ
├── scripts/            # 共通のインストール処理
├── setup.sh            # 設定ファイルのリンク配置
├── .config/            # Starship・lazygit・yazi など
├── .emacs.d/           # Emacs
├── .vim/               # Vim
├── vscode/             # VS Code の設定・拡張機能・スニペット
├── windows/            # Windows 向けの設定・導入用バッチ
├── requirements.in     # Python パッケージ
└── pyonpyon/           # ちょっとした遊び心
```

共通ツールの追加やバージョン更新は `scripts/install_common.sh` で管理．
日本語入力や Windows フォント連携は `install_wsl.sh`，VMware 連携や Linux 向けのデスクトップアプリ・フォント導入は `install.sh` にまとめている．
