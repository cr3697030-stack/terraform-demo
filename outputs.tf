output "instance_id" {
  description = "LocalStack-emulated EC2 instance ID."
  value       = aws_instance.my_ec2.id
}

output "private_ip" {
  description = "Private IP reported by LocalStack."
  value       = aws_instance.my_ec2.private_ip
}
