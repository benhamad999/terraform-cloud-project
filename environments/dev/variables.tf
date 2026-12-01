
variable "app_ami_id" {
  description = "Custom AMI ID with Nginx pre-installed"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-f]+$", var.app_ami_id))
    error_message = "The AMI ID must have a valid format, for example ami-0123456789abcdef0."
  }
}
variable "db_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}