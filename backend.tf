terraform {
  backend "s3" {
    bucket        = "mterrafrom-bucket"
    key           = "terraform-practice/terraform.tfstate"
    region        = "eu-north-1"
    use_lockfile = true
  }

}