terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

backend "s3" {
    bucket = "devops-practice-2027" # this is the bucket we created for storing the state file
    key    = "expense/terraform-expense-infra-security-group" # you should have unique keys with in the bucket, same key should not be used in other repos or tf projects
    region = "ap-southeast-2"
    dynamodb_table = "devops" # this is the table we created for locking the state file

}
}

provider "aws" {
  region = "us-east-1"
}