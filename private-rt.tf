# resource "aws_route_table" "private" {
#   vpc_id = aws_vpc.main.id
#   route {
#     cidr_block     = var.route_cidr
#     nat_gateway_id = aws_nat_gateway.nat.id
#   }
#   tags = {
#     Name = "${terraform.workspace}-private-rt"
#   }

# }
# resource "aws_route_table_association" "priv1" {
#   subnet_id      = aws_subnet.subnets["private1"].id
#   route_table_id = aws_route_table.private.id
# }

# resource "aws_route_table_association" "priv2" {
#   subnet_id      = aws_subnet.subnets["private2"].id
#   route_table_id = aws_route_table.private.id
# }
