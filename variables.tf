variable "aws_region"{
    description = "AWS region to deploy the resources"
    type = string
    default = "ap-south-1"
}

variable "instance_type"{
    description = "Ec2 instance type"
    type = string
    default = "t3.micro"
}

variable "ami_id"{
    description = "AMI ID to use for the Ec2 instance"
    type = string
    default = "ami-0f9235932f10668d4"
}

variable "environment"{
    description = "Environment name like dev,stage"
    type = string
    default = "dev"
}