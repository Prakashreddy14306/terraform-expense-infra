module "vpc" {
    source = "git::https://github.com/Prakashreddy14306/terraform-vpc-module.git?ref=main"
    project_name = var.project_name
    environment = var.environment
    vpc_cidr = var.vpc_cidr
    common_tags = var.common_tags
    vpc_tags = var.vpc_tags
    public_subnet_cidrs = var.public_subnet_cidrs
    private_subnet_cidrs = var.private_subnet_cidrs
    database_subnet_cidrs = var.database_subnet_cidrs
}

resource "aws_s3_bucket" "example" {
  bucket = "my-tf-test-bucket-2026-prakash" # this needs to be globally unique across all AWS users

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}
