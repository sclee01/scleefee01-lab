# infra/terraform — 새 EC2 점화 (substrate)

기존 VPC/subnet/SG/keypair/IAM 을 **재활용**해서 lab 작업장 EC2 한 대를 만든다.
state 는 `s3://dev-sclee01-apne1/scleefee01-lab/terraform.tfstate` (S3 native lock).

## 스펙

| 항목 | 값 |
|------|-----|
| 타입 | m7g.2xlarge (8 vCPU / 32GB, Graviton) |
| AMI | arm64 AL2023 (현재 머신 재활용) |
| 루트 | 256GB gp3 (encrypted) |
| IMDS | v2 강제 |
| 네트워킹/키/IAM | 기존 재활용 (tfvars 참조) |

## 실행

```bash
cd infra/terraform
terraform init      # S3 backend 연결
terraform plan      # 변경 미리보기 (반드시 확인)
terraform apply     # 새 EC2 점화

terraform output    # instance_id / IP / 접속 힌트
```

## 주의

- `terraform.tfvars` 의 ID 들은 현재 도쿄 환경 전용. 다른 환경이면 교체.
- backend bucket 에 versioning 켜져 있어야 state 안전 (안 켜졌으면 활성화).
- 이 EC2 가 죽어도 state(S3)+code(GitHub)만 있으면 `apply` 로 재생성.
