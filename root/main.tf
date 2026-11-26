module "ec2_instance_module" {
    source = "../child/ec2"

    # Aapke child module ke variables (agar default change karna ho toh edit karein)
    ami_values     = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
    ami_owner      = "099720109477"
    key_name       = "mykey"
    instance_type  = "t3.micro"
    instance_count = 3
}