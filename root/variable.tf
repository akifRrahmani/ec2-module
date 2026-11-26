variable "ami_owner" {
    type = string
    default = "099720109477"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "instance_count" {
    type = number
    default = 2
}