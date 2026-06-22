output "instance_id" {
  description = "새 lab 인스턴스 id"
  value       = aws_instance.lab.id
}

output "private_ip" {
  description = "프라이빗 IP (같은 VPC/SSM 으로 접속)"
  value       = aws_instance.lab.private_ip
}

output "public_ip" {
  description = "퍼블릭 IP (subnet 이 auto-assign 일 때만)"
  value       = aws_instance.lab.public_ip
}

output "ssh_hint" {
  description = "접속 힌트"
  value       = "ssh -i ~/.ssh/${aws_instance.lab.key_name}.pem ec2-user@${aws_instance.lab.private_ip}  (또는 aws ssm start-session --target ${aws_instance.lab.id})"
}
