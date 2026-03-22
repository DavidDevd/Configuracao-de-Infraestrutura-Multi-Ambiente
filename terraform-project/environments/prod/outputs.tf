output "vpc_id" {
  description = "ID da VPC de produção"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "DNS name do ALB de produção"
  value       = module.alb.alb_dns_name
}

output "alb_zone_id" {
  description = "Zone ID do ALB (para configurar Route53)"
  value       = module.alb.alb_zone_id
}

output "autoscaling_group_name" {
  description = "Nome do Auto Scaling Group de produção"
  value       = module.ec2.autoscaling_group_name
}

output "ec2_iam_role_arn" {
  description = "ARN do IAM Role das instâncias EC2"
  value       = module.ec2.ec2_iam_role_arn
}
