output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "bastion_public_ip" {
  description = "Public IP of the Bastion Host"
  value       = aws_instance.bastion.public_ip
}

output "alb_dns_name" {
  description = "The DNS name of the Load Balancer"
  value       = aws_lb.web_alb.dns_name
}