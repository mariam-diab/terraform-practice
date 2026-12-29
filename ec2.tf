resource "aws_instance" "ec2-public1" {
  ami                         = "ami-017a10509a07ac66d"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public-1.id
  associate_public_ip_address = true

  tags = {
    Name = "EC2-public1"
  }
}

resource "aws_instance" "ec2-private1" {
  ami                         = "ami-017a10509a07ac66d"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private-1.id
  associate_public_ip_address = false

  tags = {
    Name = "EC2-private1"
  }
}

resource "aws_instance" "ec2-public2" {
  ami                         = "ami-017a10509a07ac66d"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public-2.id
  associate_public_ip_address = true

  tags = {
    Name = "EC2-public2"
  }
}

resource "aws_instance" "ec2-private2" {
  ami                         = "ami-017a10509a07ac66d"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.private-2.id
  associate_public_ip_address = false

  tags = {
    Name = "EC2-private2"
  }
}