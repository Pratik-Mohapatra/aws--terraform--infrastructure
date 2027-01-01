output "vpc_id" {
  description = "ID of the custom VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.vpc.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = module.vpc.private_subnet_id
}

output "public_ec2_public_ip" {
  description = "Public IP address of the web/bastion EC2 instance"
  value       = module.ec2.public_instance_public_ip
}

output "private_ec2_private_ip" {
  description = "Private IP address of the internal EC2 instance"
  value       = module.ec2.private_instance_private_ip
}
