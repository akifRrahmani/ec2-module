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
  key_name   = var.key_name
  public_key = file("C:/Users/Lenovo/.ssh/${var.key_name}.pub")
}

#create Security Group

resource "aws_security_group" "web-sg" {
  name = "web-sg"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


# instance create
resource "aws_instance" "terra" {
  ami                    = data.aws_ami.ubutu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.web-sg.id]
  count                  = var.instance_count
  # Configure storage
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = false
  }
  tags = {
    Name = "using-terra-${count.index + 1}"
  }
}






