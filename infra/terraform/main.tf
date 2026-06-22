# 새 EC2 = lab 작업장. 기존 VPC/subnet/SG/keypair/IAM 재활용.
resource "aws_instance" "lab" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = var.key_name
  iam_instance_profile   = var.iam_instance_profile

  # 퍼블릭 서브넷(IGW)이라 public IP 명시적으로 할당 → 직접 SSH 가능
  associate_public_ip_address = var.assign_public_ip

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required" # IMDSv2 강제
  }

  tags = {
    Name      = var.instance_name
    Project   = "scleefee01-lab"
    Owner     = "sclee01"
    ManagedBy = "terraform"
  }
}
