
output "vpc_id" {
  description = "Development VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Development public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "app_subnet_ids" {
  description = "Development private application subnet IDs"
  value       = module.network.app_subnet_ids
}

output "db_subnet_ids" {
  description = "Development private database subnet IDs"
  value       = module.network.db_subnet_ids
}

output "alb_security_group_id" {
  description = "Development ALB Security Group ID"
  value       = module.security.alb_security_group_id
}

output "app_security_group_id" {
  description = "Development App Security Group ID"
  value       = module.security.app_security_group_id
}

output "database_security_group_id" {
  description = "Development Database Security Group ID"
  value       = module.security.database_security_group_id
}

output "alb_dns_name" {
  description = "Development ALB DNS name"
  value       = module.load_balancer.alb_dns_name
}

output "target_group_arn" {
  description = "Development target group ARN"
  value       = module.load_balancer.target_group_arn
}

output "launch_template_id" {
  description = "Development Launch Template ID"
  value       = module.compute.launch_template_id
}

output "autoscaling_group_name" {
  description = "Development Auto Scaling Group name"
  value       = module.compute.autoscaling_group_name
}

output "autoscaling_group_arn" {
  description = "Development Auto Scaling Group ARN"
  value       = module.compute.autoscaling_group_arn
}
output "storage_bucket_name" {
  description = "Application S3 bucket name"
  value       = module.storage.bucket_id
}

output "storage_bucket_arn" {
  description = "Application S3 bucket ARN"
  value       = module.storage.bucket_arn
}