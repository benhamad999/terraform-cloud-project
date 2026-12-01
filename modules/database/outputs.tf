
output "db_instance_id" {
  description = "RDS database instance ID"
  value       = aws_db_instance.main.id
}

output "db_instance_arn" {
  description = "RDS database instance ARN"
  value       = aws_db_instance.main.arn
}

output "db_endpoint" {
  description = "RDS database endpoint"
  value       = aws_db_instance.main.endpoint
}

output "db_address" {
  description = "RDS database hostname"
  value       = aws_db_instance.main.address
}

output "db_port" {
  description = "RDS database port"
  value       = aws_db_instance.main.port
}

output "db_name" {
  description = "Initial database name"
  value       = aws_db_instance.main.db_name
}

output "db_subnet_group_name" {
  description = "RDS subnet group name"
  value       = aws_db_subnet_group.main.name
}
