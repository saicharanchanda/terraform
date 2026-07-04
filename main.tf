terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }


backend "s3" {
  bucket = "charan-terraform-state-2026"
  key    = "day1/terraform.tfstate"
  region = "ap-south-1"
  encrypt = true
  dynamodb_table = "terraform-state-lock"
}
}

provider "aws" {
  region = var.aws_region
}

locals {
  environment = terraform.workspace == "default" ? "dev" : terraform.workspace
}
module "dev" {
  source = "./modules/ec2"
  environment = local.environment
  instance_type = var.instance_type
  ami_id = var.ami_id
    }