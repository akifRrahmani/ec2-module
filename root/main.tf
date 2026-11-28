module "ec2_instance_module" {
    source = "../child/ec2"

    # Aapke child module ke variables (agar default change karna ho toh edit karein)
    ami_values     = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
    ami_owner      = var.ami_owner
    key_name       = "mykey"
    instance_type  = var.instance_type
    instance_count = var.instance_count
    #source = "../child/ec2"
    env    = "prod"
  # ... your other variables ...
}


module "ec2_instance_module_for_dev" {
    source = "../child/ec2"

    # Aapke child module ke variables (agar default change karna ho toh edit karein)
    ami_values     = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
    ami_owner      = var.ami_owner
    key_name       = "mykey"
    instance_type  = var.instance_type_dev
    instance_count = var.instance_count_dev
    env    = "dev"
}



