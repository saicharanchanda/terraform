variable "instance_type" {
    description = "Ec2 instance type"
    type = string
}

variable "ami_id" {
    description = "AMI ID to use for the instance"
    type = string
}

variable "environment" {
    description = "Environment name(dev, staging, prod)"
    type = string
}

variable "aws_region" {
    description = "AWS region"
    type = string
    default = "ap-south-1"
}