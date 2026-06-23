# Day 02 — 2026-06-23

> 어제(Day01) 설계한 뼈대를 **실제로 점화**한 날. legacy EC2(발사대)에서 terraform으로 새 lab EC2를 띄우고 GitHub에 push까지.

## 한 일
- **terraform `init`/`plan`/`apply`** → 새 lab EC2 점화. state는 S3 백엔드(`dev-sclee01-apne1/scleefee01-lab/terraform.tfstate`).
- **GitHub 계정 정정** — 머신 기본 SSH 키는 `scleefee01`에 묶여 있었으나, 쓰려던 계정은 **`sclee01`**. git 전역 이메일 `scleefee01@gmail.com` → **`scleefe01@gmail.com`**로 변경.
- **`sclee01`용 새 SSH 키 발급**: `~/.ssh/id_ed25519_sclee01` (같은 키를 두 GitHub 계정에 못 붙이므로 신규). 공개키 sclee01에 등록 + `~/.ssh/config`에 alias `github.com-sclee01` 추가.
- **private repo `sclee01/scleefee01-lab` 생성 + `master` push.**
- **`.terraform.lock.hcl` 추적**(`.gitignore`에서 제외) — provider `aws 5.100.0` 고정. 재현성+체크섬 보안. (commit `1e3c3f8`)
- **SG 인바운드 추가** — `sg-0958e453eecf3de10`에 `22 from 10.160.0.0/16`(intra-VPC SSH) 규칙 `sgr-03484a287763bb82e`. 기존엔 노트북 IP(`119.206.206.251/32`)만 허용이라 legacy EC2에서 SSH 불가했음.
- **새 박스 SSH 접속 확인** — private IP로 접속 성공. 상태: 맨몸 AL2023 arm64, git/mise/terraform/docker/make/gcc **전부 미설치**, 개인 키 없음.

## 막힌 점
- (해결) 머신 기본 키가 `scleefee01`에 묶여 `sclee01` push 불가 → `sclee01` 전용 새 키 발급 + ssh alias.
- (해결) 새 박스 공인 IP SSH 타임아웃 → SG가 노트북 IP만 허용. VPC CIDR(`10.160.0.0/16`) 인바운드 추가로 해결.
- (미해결/보강필요) **README 부팅 절차 갭**: ① 새 박스에 `git`이 기본 미설치 → `sudo dnf install -y git` 선행 필요. ② private repo라 clone 전에 키 배치 단계 필요. → `setup/` 또는 user_data에 반영할 것.

## 해결
- 새 EC2 가동 + GitHub(`sclee01`) 단일 원천 확보. legacy → GitHub push 경로 완성.

## 내일 (새 EC2에서 직접 한 블록씩)
- [ ] 새 EC2 접속 → `sudo dnf install -y git`
- [ ] `sclee01` 키 배치(신규 발급+등록 또는 `id_ed25519_sclee01` 복사) → `git clone`
- [ ] `./setup/bootstrap.sh` 로 환경 복원 검증 (dotfiles 심링크 + mise go/java/rust)
- [ ] 첫 프로젝트(olake?) 폴더를 규격대로 세팅
- [ ] (보강) `setup/`에 git 설치 + 키 배치 단계 추가 / Day3 SSM deploy key 자동화 검토
- [ ] 안 쓸 때 인스턴스 **stop** (m7g.2xlarge ~$0.38/hr 과금)

## 참고 (레퍼런스 — 새 박스 Claude가 이어받을 좌표)
| 항목 | 값 |
|---|---|
| 인스턴스 | `i-069cb8892190abbe8` (m7g.2xlarge, 256GB gp3, arm64 AL2023) |
| public IP | `35.78.190.243` |
| private IP | `10.160.22.218` |
| region / VPC | `ap-northeast-1` / `vpc-0173fc9426198c8af` (CIDR `10.160.0.0/16`) |
| SG | `sg-0958e453eecf3de10` (+ rule `sgr-03484a287763bb82e` = 22 from VPC) |
| key pair (SSH 접속) | `dataeng-sclee01-tokyo` (`~/.ssh/dataeng-sclee01-tokyo.pem`) |
| GitHub | `sclee01/scleefee01-lab` (alias `github.com-sclee01`, key `id_ed25519_sclee01`) |
| TF backend | `s3://dev-sclee01-apne1/scleefee01-lab/terraform.tfstate` |
| git 신원 | `Seungchul Lee <scleefe01@gmail.com>` |
