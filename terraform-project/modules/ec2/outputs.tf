output "autoscaling_group_name" {
  description = "Nome do Auto Scaling Group"
  value       = aws_autoscaling_group.app.name
}

output "launch_template_id" {
  description = "ID do Launch Template"
  value       = aws_launch_template.app.id
}

output "ec2_iam_role_arn" {
  description = "ARN do IAM Role das instâncias EC2"
  value       = aws_iam_role.ec2.arn
}

output "ec2_instance_profile_name" {
  description = "Nome do Instance Profile"
  value       = aws_iam_instance_profile.ec2.name
}
