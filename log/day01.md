# Day 01 — 2026-06-22

## 한 일
- "매일 성장하는 나" harness 설계 확정. 최종 목표: 이직.
- 폴더 구조 결정: `lab`(척추) / `scleefee01-<프로젝트>`(자급자족) / `scleefee01-learn`(기반 학습).
- 단일 규칙 "주인이 가진다" 정립 — setup·troubleshooting 은 주인 따라, dayN.md 만 글로벌.
- 버전관리: `mise` 단일화 (시스템 기본 java/go 는 shim 으로 가림).
- git config 를 `setup/dotfiles/gitconfig` 로 버전관리 (손으로 안 침).
- terraform 작성: 기존 도쿄 환경 재활용해 m7g.2xlarge 새 EC2 점화 준비. state 는 S3.
- legacy(현재 EC2)는 발사대 — push 후 버림. GitHub 가 진실의 원천.

## 막힌 점
- (해결됨) troubleshooting 을 lab 글로벌로 둘지 → "주인이 가진다" 원칙 위반이라 프로젝트별로 정정.
- 갓 태어난 EC2 의 GitHub 인증 → Day1 은 수동 `gh auth login`, 자동화(SSM deploy key)는 로드맵.

## 해결
- 구조 일관성 확보. lab 뼈대 + terraform + setup 스크립트 전부 생성 완료.

## 내일
- [ ] GitHub `scleefee01-lab` private repo 생성 + push
- [ ] `terraform init/plan/apply` → 새 EC2 점화
- [ ] 새 EC2 SSH → clone → `./setup/bootstrap.sh` 로 환경 복원 검증
- [ ] 첫 프로젝트(olake?) 폴더를 규격대로 세팅
