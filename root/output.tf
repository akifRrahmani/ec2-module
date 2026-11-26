output "ec2_public_ip" {
    description = "Public IP addresses of the EC2 instances"
    value       = module.ec2_instance_module.public_ip
}

output "ec2_instance_id" {
    description = "IDs of the EC2 instances"
    value       = module.ec2_instance_module.instance_id
}

output "ec2_private_ip" {
    description = "Private IP addresses of the EC2 instances"
    value       = module.ec2_instance_module.private_ip
}