#!/usr/bin/env bash
# bootstrap.sh — 새 EC2를 "나답게" 만드는 한 방 스크립트.
# git clone 후 `./setup/bootstrap.sh` 한 번이면 환경 복원.
set -euo pipefail
SETUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES="$SETUP_DIR/dotfiles"

echo "==> dotfiles 심링크 (버전관리된 설정을 홈에 연결)"
ln -sf "$DOTFILES/gitconfig"         "$HOME/.gitconfig"
ln -sf "$DOTFILES/gitignore_global"  "$HOME/.gitignore_global"
echo "    git 신원: $(git config --get user.name) <$(git config --get user.email)>"

echo "==> mise 활성화 라인 ~/.bashrc 보장 (멱등)"
LINE='eval "$(~/.local/bin/mise activate bash)"'
grep -qF "$LINE" "$HOME/.bashrc" 2>/dev/null || echo "$LINE" >> "$HOME/.bashrc"

echo "==> 툴체인 설치"
"$SETUP_DIR/install-toolchain.sh"

echo ""
echo "✅ bootstrap 완료. 'source ~/.bashrc' 또는 재로그인 후 go/java/rust 사용 가능."
