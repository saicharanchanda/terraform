output "instance_id"{
    description = "The ID of the EC2 instance"
    value = aws_instance.my_first_server.id
}

output "instance_public_ip" {
    description = "The public IP of the EC2 instance"
    value = aws_instance.my_first_server.public_ip
}

output "Securtiy_group_id" {
    description = "The ID of the Security Group"
    value = aws_security_group.my_sg.id
}
