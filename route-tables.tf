resource "aws_route_table" "rt" {
  for_each = toset(["public", "private"])

  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = var.route_cidr
    gateway_id     = each.key == "public" ? aws_internet_gateway.igw.id : null
    nat_gateway_id = each.key == "private" ? aws_nat_gateway.nat.id : null
  }

  tags = {
    Name = "${terraform.workspace}-${each.key}-rt"
  }
}