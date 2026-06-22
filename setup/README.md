# setup — 머신 베이스라인

새 EC2를 "나답게" 만드는 것들. **손으로 설정하지 말고 여기 파일로 관리** → 새 머신마다 동일 복원.

## 한 방 실행

```bash
./setup/bootstrap.sh   # dotfiles 심링크 + mise + 툴체인
```

## 구성

| 파일 | 역할 |
|------|------|
| `bootstrap.sh` | 전체 오케스트레이션 (clone 후 한 번) |
| `install-toolchain.sh` | mise 설치 + go/java/rust |
| `mise.global.toml` | 글로벌 기본 버전 (진실의 원천) |
| `dotfiles/gitconfig` | git 설정 — 손으로 안 침, 여기서 관리 |
| `dotfiles/gitignore_global` | 전역 무시 패턴 |

## git 관리 메모

- git config는 `dotfiles/gitconfig` 에만 존재 → `~/.gitconfig` 는 그걸 가리키는 심링크.
- 바꾸려면 `dotfiles/gitconfig` 수정 후 commit. 절대 `git config --global` 로 직접 치지 말 것 (그러면 심링크 깨지고 추적 안 됨).
- 신원: `SC Lee <scleefe01@gmail.com>` (GitHub 계정 이메일).

## 버전 전환 원리 (mise)

- 글로벌 = `mise.global.toml`. 프로젝트 = 그 repo의 `.mise.toml` 이 덮어씀.
- 디렉토리 들어가면 자동 전환. 시스템 기본 java/go 는 shim 이 가려서 안 싸움.
- 새 언어 추가: `mise use -g <tool>@<ver>` 또는 `mise.global.toml` 편집.
