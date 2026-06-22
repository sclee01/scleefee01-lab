terraform {
  required_version = ">= 1.10"

  # S3 native lockfile (use_lockfile) — DynamoDB 테이블 불필요 (TF 1.10+).
  backend "s3" {
    bucket       = "dev-sclee01-apne1"
    key          = "scleefee01-lab/terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}
