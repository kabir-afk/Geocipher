# generating key pair
resource "aws_key_pair" "my_key" {
  key_name   = "terraform-key-ec2.pub"
  public_key = file("terraform-key-ec2.pub")
}

# creating VPC and security group
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "allow_ssh" {
  name        = "allow ssh"
  description = "Allow SSH access from anywhere to VM"
  vpc_id      = aws_default_vpc.default.id

  # inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # outbound rules
  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
  }
}

# deploying EC2 instance

resource "aws_instance" "backend" {
  for_each = tomap({
    large_instance = "t3.small"
    small_instance = "t3.micro"
  })
  key_name        = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  ami                    = var.ec2_ami_id
  instance_type           = each.value

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }
  tags = {
    Name = each.key
  }
}