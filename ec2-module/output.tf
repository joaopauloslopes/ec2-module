output "instance_public_ip" {
  description = "EC2 public instance IP"
  value       = aws_instance.ec2_instance_default.public_ip
}
output "instance_privete_ip" {
  description = "EC2 private instance IP"
  value       = aws_instance.ec2_instance_default.private_ip
}

output "instance_az" {
  description = "EC2 availability Zone"
  value       = aws_instance.ec2_instance_default.availability_zone
}
