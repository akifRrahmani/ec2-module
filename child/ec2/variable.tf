variable "ami_values" {
  type    = string
  default = "ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"
}

variable "ami_owner" {
  type    = string
  default = "099720109477"
}

variable "key_name" {
  type    = string
  default = "mykey"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "instance_count" {
  type    = number
  default = 3
}


variable "env" {
  type        = string
  description = "Environment name (e.g., prod, dev)"
}

#sg
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "ports" {
  type    = list(number)
  default = [22, 80, 443] # Jitne ports kholne hon unki list
}