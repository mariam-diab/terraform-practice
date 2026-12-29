resource "aws_subnet" "public-1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.16.1.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "public-1"
  }

}
resource "aws_subnet" "private-1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.16.2.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "private-1"
  }

}
resource "aws_subnet" "public-2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.16.3.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "public-2"
  }

}
resource "aws_subnet" "private-2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "172.16.4.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "private-2"
  }

}
