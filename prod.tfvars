vpc_cidr = "172.18.0.0/16"
# public-1_subnet_cidr  = "172.18.1.0/24"
# private-1_subnet_cidr = "172.18.2.0/24"
# public-2_subnet_cidr  = "172.18.3.0/24"
# private-2_subnet_cidr = "172.18.4.0/24"
subnets = {
  public1  = { cidr = "172.18.1.0/24", az = "eu-north-1a" }
  private1 = { cidr = "172.18.2.0/24", az = "eu-north-1a" }
  public2  = { cidr = "172.18.3.0/24", az = "eu-north-1b" }
  private2 = { cidr = "172.18.4.0/24", az = "eu-north-1b" }
}