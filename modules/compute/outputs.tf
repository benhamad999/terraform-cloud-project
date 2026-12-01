
output "launch_template_id" {
  description = "ID of the application launch template"
  value       = aws_launch_template.app.id
}

output "autoscaling_group_name" {
  description = "Name of the application Auto Scaling Group"
  value       = aws_autoscaling_group.app.name
}

output "autoscaling_group_arn" {
  description = "ARN of the application Auto Scaling Group"
  value       = aws_autoscaling_group.app.arn
}

output "min_size" {
  description = "Minimum number of EC2 instances"
  value       = aws_autoscaling_group.app.min_size
}

output "desired_capacity" {
  description = "Desired number of EC2 instances"
  value       = aws_autoscaling_group.app.desired_capacity
}

output "max_size" {
  description = "Maximum number of EC2 instances"
  value       = aws_autoscaling_group.app.max_size
}
