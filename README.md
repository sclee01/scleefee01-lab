# scleefee01-lab

> 매일 블록 쌓듯 성장하는 나의 작업장 척추(spine).
> 시작: Day 1 — 2026-06-22

이 repo는 **코드를 담지 않고 가리킨다.** 머신을 만드는 법(terraform), 머신을 나답게 만드는 법(setup), 그리고 매일의 타임라인(log)을 담는다. 실제 프로젝트와 학습은 형제 폴더에 있고 여기서 링크로 인덱싱한다.

## 구조

```
scleefee01-lab/
├── infra/terraform/   머신 만드는 코드 (substrate) — 새 EC2 + S3 backend
├── setup/             머신 베이스라인 — mise(툴체인) + dotfiles(git 등)
├── log/dayNN.md       글로벌 타임라인 (유일하게 안 쪼개지는 것)
├── troubleshooting/   머신/infra/mise/terraform 에러만 (lab이 주인인 것)
└── README.md          이 지도
```

## 단일 규칙 — "주인이 가진다"

| 종류 | 위치 |
|------|------|
| 머신 만드는 코드 (substrate) | `lab/infra/` |
| setup / troubleshooting | **주인 따라** — 프로젝트 거면 그 프로젝트 안, 머신 거면 lab |
| dayN.md (타임라인) | **lab/log/ 글로벌** (너는 하나, 타임라인도 하나) |
| README 인덱스 | lab (내용 복사 X, 가리키기 O) |

- **프로젝트** (오픈소스/내작업) → `scleefee01-<이름>/` 자급자족 (`CLAUDE.md` + `SETUP.md` + `scripts/` + `troubleshooting/` + `.mise.toml`)
- **기반 학습** → `scleefee01-learn/<언어>/`
- olake↔go 같은 관계는 폴더 중첩이 아니라 **dayN.md 링크**로 연결

## 인덱스 (프로젝트 / 학습 — 링크로 가리킴)

| 이름 | 종류 | 기반 | 비고 |
|------|------|------|------|
| _(아직 없음 — 새 EC2 부팅 후 추가)_ | | | |

## 새 머신 부팅 절차

```bash
# 1) 새 EC2 SSH 접속 후
git clone <this-repo> ~/scleefee01-lab
cd ~/scleefee01-lab
# 2) 머신을 나답게
./setup/bootstrap.sh
# 3) 오늘부터 작업 → 매일 log/dayNN.md 기록 → commit/push
```

## 로드맵

- [x] **Day 1–2**: lab 뼈대 + terraform으로 새 EC2 점화 + GitHub(`sclee01`) push (→ `log/day02.md`)
- [ ] (Day 3쯤) terraform user_data + SSM deploy key로 **clone 자동화** (B안)
- [ ] 기존 `scleefee01-infra/til.sh`(세션→TIL 요약) 이식
