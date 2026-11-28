#creat AMI 

data "aws_ami" "ubutu" {
  most_recent = true
  filter {
    name   = "name"
    values = [var.ami_values]
  }
  owners = [var.ami_owner]
}

# create key-pair

resource "aws_key_pair" "mykey" {
  key_name   = "${var.key_name}-${var.env}"
  public_key = file("C:/Users/Lenovo/.ssh/${var.key_name}.pub")
}


#create Security Group

resource "aws_security_group" "web_sg" {
count = var.instance_count
name_prefix = "web-sg-${var.env}-${count.index + 1}-"
description = "Dynamic Security Group ${count.index + 1}"

dynamic "ingress" {
for_each = var.ports
content {
from_port = ingress.value
to_port = ingress.value
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
}

egress {
from_port = 0
to_port = 0
protocol = "-1"
cidr_blocks = ["0.0.0.0/0"]
}

lifecycle {
create_before_destroy = true
}
}


# instance create
resource "aws_instance" "terra" {
  count                  = var.instance_count
  ami                    = data.aws_ami.ubutu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.web_sg[count.index].id]

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = false
  }

  tags = {
    Name = "using-terra-${var.env}-${count.index + 1}"
  }
}
