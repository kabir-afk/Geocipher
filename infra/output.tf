output "ec2_public_ip" {
  value = values(aws_instance.backend)[*].public_ip
}
output "ec2_public_dns" {
  value = values(aws_instance.backend)[*].public_dns
}