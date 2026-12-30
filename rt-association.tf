resource "aws_route_table_association" "assoc" {
  for_each = var.subnets

  subnet_id      = aws_subnet.subnets[each.key].id
  route_table_id = startswith(each.key, "public") ? aws_route_table.rt["public"].id : aws_route_table.rt["private"].id
}