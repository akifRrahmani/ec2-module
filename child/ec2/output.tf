output "public_ip" {
  value = aws_instance.terra[*].public_ip
}

output "instance_id" {
  value = aws_instance.terra[*].id
}

output "private_ip" {
  value = aws_instance.terra[*].private_ip
}

output "security_group_ids" {
  value = aws_security_group.web_sg[*].id
}