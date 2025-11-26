# --- PATH / rbenv ---
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init - zsh)"

# --- ls カラーとエイリアス ---
export LSCOLORS=acfxcxdxbxegedabagacad
alias ls='ls -G'
alias ll='ls -l'
alias la='ls -la'

# --- Rosetta2経由 Homebrew（必要な人だけ） ---
alias brew='arch -arm64 brew'

# --- 補完 ---
fpath=(/usr/local/share/zsh-completions $fpath)
autoload -Uz compinit
compinit

# ※ bash用 git-prompt.sh は削除（zsh独自の実装を下で用意）
# source /opt/homebrew/Cellar/git/2.49.0/etc/bash_completion.d/git-prompt.sh

# --- プロンプト（ASCII のみ） ---
setopt PROMPT_SUBST

# OSタグ（絵文字を使わない）
os_tag() {
  case "$OSTYPE" in
    darwin*)  echo "[mac]"   ;;
    linux*)   echo "[linux]" ;;
    msys*|cygwin*|win*) echo "[win]" ;;
    *)        echo "[host]"  ;;
  esac
}

# Git ブランチ名（リポジトリ内のみ）
git_branch() {
  local b
  b=$(git symbolic-ref --short HEAD 2>/dev/null)
  if [[ -n $b ]]; then
    echo " | git:$b"
  fi
}

# 可変情報を毎回更新
precmd() {
  OS_TAG="$(os_tag)"
  GIT_SEG="$(git_branch)"
  TIME_SEG="$(date +%H:%M:%S)"
}

# 2行プロンプト
# 例: [mac] user@host | ~/path | git:main | 15:02:28
#     $
PROMPT='%F{white}${OS_TAG}%f %F{14}%n@%m%f | %F{12}%~%f${GIT_SEG} | %F{6}${TIME_SEG}%f
$ '