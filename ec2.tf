resource "aws_instance" "ec2-public1" {
  ami                         = var.ami
  instance_type               = var.instance_t3_micro
  subnet_id                   = aws_subnet.public-1.id
  associate_public_ip_address = true

  tags = {
    Name = "${terraform.workspace}-EC2-public1"
  }
}

resource "aws_instance" "ec2-private1" {
  ami                         = var.ami
  instance_type               = var.instance_t3_micro
  subnet_id                   = aws_subnet.private-1.id
  associate_public_ip_address = false

  tags = {
    Name = "${terraform.workspace}-EC2-private1"
  }
}

resource "aws_instance" "ec2-public2" {
  ami                         = var.ami
  instance_type               = var.instance_t3_micro
  subnet_id                   = aws_subnet.public-2.id
  associate_public_ip_address = true

  tags = {
    Name = "${terraform.workspace}-EC2-public2"
  }
}

resource "aws_instance" "ec2-private2" {
  ami                         = var.ami
  instance_type               = var.instance_t3_micro
  subnet_id                   = aws_subnet.private-2.id
  associate_public_ip_address = false

  tags = {
    Name = "${terraform.workspace}-EC2-private2"
  }
}