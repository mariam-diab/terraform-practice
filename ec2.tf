# resource "aws_instance" "ec2-public1" {
#   ami                         = var.ami
#   instance_type               = var.instance_t3_micro
#   subnet_id                   = aws_subnet.subnets["public1"].id
#   associate_public_ip_address = true

#   tags = {
#     Name = "${terraform.workspace}-EC2-public1"
#   }
# }

# resource "aws_instance" "ec2-private1" {
#   ami                         = var.ami
#   instance_type               = var.instance_t3_micro
#   subnet_id                   = aws_subnet.subnets["private1"].id
#   associate_public_ip_address = false

#   tags = {
#     Name = "${terraform.workspace}-EC2-private1"
#   }
# }

# resource "aws_instance" "ec2-public2" {
#   ami                         = var.ami
#   instance_type               = var.instance_t3_micro
#   subnet_id                   = aws_subnet.subnets["public2"].id
#   associate_public_ip_address = true

#   tags = {
#     Name = "${terraform.workspace}-EC2-public2"
#   }
# }

# resource "aws_instance" "ec2-private2" {
#   ami                         = var.ami
#   instance_type               = var.instance_t3_micro
#   subnet_id                   = aws_subnet.subnets["private2"].id
#   associate_public_ip_address = false

#   tags = {
#     Name = "${terraform.workspace}-EC2-private2"
#   }
# }

resource "aws_instance" "ec2" {
  for_each                    = var.subnets
  ami                         = var.ami
  instance_type               = var.instance_t3_micro
  subnet_id                   = aws_subnet.subnets[each.key].id
  associate_public_ip_address = startswith(each.key, "public")

  tags = {
    Name = "${terraform.workspace}-EC2-${each.key}"
  }
}