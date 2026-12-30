# resource "aws_route_table" "public" {
#   vpc_id = aws_vpc.main.id
#   route {
#     cidr_block = var.route_cidr
#     gateway_id = aws_internet_gateway.igw.id
#   }
#   tags = {
#     Name = "${terraform.workspace}-public-rt"
#   }

# }
# resource "aws_route_table_association" "pub1" {
#   subnet_id      = aws_subnet.subnets["public1"].id
#   route_table_id = aws_route_table.public.id
# }

# resource "aws_route_table_association" "pub2" {
#   subnet_id      = aws_subnet.subnets["public2"].id
#   route_table_id = aws_route_table.public.id
# }
