output "instance_id" {
    description = "Instance ID"
    value = aws_instance.ec2_instance.id
}

output "instance_public_ip"{
    description = "Instance Public IP of EC2 Instance"
    value = aws_instance.ec2_instance.public_ip
}

output "security_group_id"{
    description = "Security Group ID"
    value = aws_security_group.sg.id
}