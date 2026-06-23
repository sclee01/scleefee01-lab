#!/usr/bin/env bash
# bootstrap.sh — 새 EC2를 "나답게" 만드는 한 방 스크립트.
# git clone 후 `./setup/bootstrap.sh` 한 번이면 환경 복원.
#   - git 설치
#   - dotfiles 심링크 (git 신원/ignore)
#   - GitHub용 SSH 키 생성 (등록은 수동)
#   - Claude Code 설치
#   - mise 활성화 + 툴체인(go/java/rust) 설치
# 멱등(idempotent): 여러 번 돌려도 안전.
set -euo pipefail
SETUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES="$SETUP_DIR/dotfiles"

echo "==> git 설치 (없으면)"
if ! command -v git >/dev/null 2>&1; then
  sudo yum install -y git
fi

echo "==> dotfiles 심링크 (버전관리된 설정을 홈에 연결)"
ln -sf "$DOTFILES/gitconfig"         "$HOME/.gitconfig"
ln -sf "$DOTFILES/gitignore_global"  "$HOME/.gitignore_global"
echo "    git 신원: $(git config --get user.name) <$(git config --get user.email)>"

echo "==> GitHub용 SSH 키 생성 (없으면)"
SSH_KEY="$HOME/.ssh/id_ed25519"
if [ -f "$SSH_KEY" ]; then
  echo "    이미 존재: $SSH_KEY"
else
  mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
  ssh-keygen -t ed25519 -C "$(git config --get user.email)" -f "$SSH_KEY" -N ""
fi
echo "    공개키 — GitHub(Settings > SSH and GPG keys > New SSH key)에 등록:"
cat "${SSH_KEY}.pub"
echo "    등록 후 테스트:  ssh -T git@github.com"

echo "==> Claude Code 설치 (없으면)"
if ! command -v claude >/dev/null 2>&1; then
  curl -fsSL https://claude.ai/install.sh | bash
  grep -qF '.local/bin' "$HOME/.bashrc" 2>/dev/null \
    || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

echo "==> mise 활성화 라인 ~/.bashrc 보장 (멱등)"
LINE='eval "$(~/.local/bin/mise activate bash)"'
grep -qF "$LINE" "$HOME/.bashrc" 2>/dev/null || echo "$LINE" >> "$HOME/.bashrc"

echo "==> 툴체인 설치"
"$SETUP_DIR/install-toolchain.sh"

echo ""
echo "bootstrap 완료. 'source ~/.bashrc' 또는 재로그인 후 go/java/rust 사용 가능."
