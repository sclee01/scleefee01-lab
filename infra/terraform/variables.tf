variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-1"
}

variable "instance_name" {
  description = "Name tag for the lab instance"
  type        = string
  default     = "scleefee01-lab"
}

variable "instance_type" {
  description = "EC2 instance type (Graviton)"
  type        = string
  default     = "m7g.2xlarge"
}

variable "ami_id" {
  description = "AMI id (arm64 AL2023, reused from current machine)"
  type        = string
}

variable "subnet_id" {
  description = "Existing subnet to reuse"
  type        = string
}

variable "security_group_id" {
  description = "Existing security group to reuse"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair to reuse"
  type        = string
}

variable "iam_instance_profile" {
  description = "Existing instance profile to reuse"
  type        = string
}

variable "root_volume_size" {
  description = "Root EBS size in GiB"
  type        = number
  default     = 256
}

variable "assign_public_ip" {
  description = "퍼블릭 IP 할당 (퍼블릭 서브넷 + 직접 SSH 용)"
  type        = bool
  default     = true
}
