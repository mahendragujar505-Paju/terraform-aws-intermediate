output "app_security_group_id" {
  description = "Application security group ID"
  value       = aws_security_group.app.id
}

output "launch_template_id" {
  description = "EC2 launch template ID"
  value       = aws_launch_template.app.id
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.app.name
}
