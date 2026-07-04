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
  name_prefix = "terraform-${var.environment}"
  common_tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_security_group" "my_sg" {
  name_prefix = "terraform-sg-"
  description = "Security group for terraform learning"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-sg"
  })
}

resource "aws_instance" "my_first_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-server"
  })
}