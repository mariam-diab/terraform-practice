variable "aws_region" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

# variable "public-1_subnet_cidr" {
#   type = string
# }

# variable "private-1_subnet_cidr" {
#   type = string
# }
# variable "public-2_subnet_cidr" {
#   type = string
# }

# variable "private-2_subnet_cidr" {
#   type = string
# }

# variable "az_a" {
#   type = string
# }
# variable "az_b" {
#   type = string
# }

variable "ami" {
  type = string
}
variable "instance_t3_micro" {
  type = string
}
variable "route_cidr" {
  type = string
}
variable "subnets" {
  type = map(object({
    cidr = string
    az   = string
  }))
}