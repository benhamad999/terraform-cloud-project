
output "terraform_state_bucket_name" {
  description = "Existing S3 bucket used for Terraform remote state"
  value       = "cloud5-terraform-state-d7984f95a9cffb29"
}

output "terraform_state_bucket_region" {
  description = "AWS region of the Terraform state bucket"
  value       = "us-east-1"
}
