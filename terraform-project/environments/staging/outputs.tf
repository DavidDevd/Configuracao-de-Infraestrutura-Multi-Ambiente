output "vpc_id" {
  description = "ID da VPC do ambiente staging"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "DNS name do ALB - acesse a aplicação por aqui"
  value       = module.alb.alb_dns_name
}

output "autoscaling_group_name" {
  description = "Nome do Auto Scaling Group"
  value       = module.ec2.autoscaling_group_name
}
