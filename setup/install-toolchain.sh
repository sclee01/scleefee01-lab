#!/usr/bin/env bash
# install-toolchain.sh — mise 단일 버전매니저로 go/java/rust 설치.
# 멱등(idempotent): 여러 번 돌려도 안전. 새 EC2에서 한 번 실행.
set -euo pipefail
SETUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> [1/3] mise 설치 (없으면)"
if ! command -v mise >/dev/null 2>&1; then
  curl -fsSL https://mise.run | sh
fi
export PATH="$HOME/.local/bin:$PATH"

echo "==> [2/3] 글로벌 버전 설정 심링크 (mise.global.toml → ~/.config/mise/config.toml)"
mkdir -p "$HOME/.config/mise"
ln -sf "$SETUP_DIR/mise.global.toml" "$HOME/.config/mise/config.toml"

echo "==> [3/3] 툴체인 설치 (go/java/rust)"
mise install
mise current

cat <<'EON'

✅ 툴체인 설치 완료.
   shell 에 mise 활성화가 안 돼 있으면 ~/.bashrc 에 아래 추가:
     eval "$(~/.local/bin/mise activate bash)"
   그러면 디렉토리별 .mise.toml 로 버전 자동 전환됨.
EON
