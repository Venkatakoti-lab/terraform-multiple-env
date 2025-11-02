terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket         = "kanakam-remote-state-dev"
    region         = "us-east-1"
    key            = "expense-infra-dev"
    dynamodb_table = "kanakam-remote-state-dev"
  }
}
provider "aws" {
  region = "us-east-1"
}