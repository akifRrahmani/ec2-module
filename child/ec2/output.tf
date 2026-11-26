output "public_ip" {
  value = aws_instance.terra[*].public_ip
}

output "instance_id" {
  value = aws_instance.terra[*].id
}

output "private_ip" {
  value = aws_instance.terra[*].private_ip
}