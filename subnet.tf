# resource "aws_subnet" "public-1" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = var.public-1_subnet_cidr
#   availability_zone = var.az_a
#   tags = {
#     Name = "${terraform.workspace}-public-1"
#   }

# }
# resource "aws_subnet" "private-1" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = var.private-1_subnet_cidr
#   availability_zone = var.az_b
#   tags = {
#     Name = "${terraform.workspace}-private-1"
#   }

# }
# resource "aws_subnet" "public-2" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = var.public-2_subnet_cidr
#   availability_zone = var.az_a
#   tags = {
#     Name = "${terraform.workspace}-public-2"
#   }

# }
# resource "aws_subnet" "private-2" {
#   vpc_id            = aws_vpc.main.id
#   cidr_block        = var.private-2_subnet_cidr
#   availability_zone = var.az_b
#   tags = {
#     Name = "${terraform.workspace}-private-2"
#   }

# }
resource "aws_subnet" "subnets" {
  for_each = var.subnets

  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value.cidr
  availability_zone = each.value.az

  tags = {
    Name = "${terraform.workspace}-${each.key}"
  }
}