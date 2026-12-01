
variable "project_name" {
  description = "Name of the Terraform project"
  type        = string
  default     = "terraform-cloud-project"
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be dev, test, or prod."
  }
}

variable "vpc_id" {
  description = "ID of the VPC where the ALB will be deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs of the public subnets used by the ALB"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_ids) == 2
    error_message = "The ALB requires exactly two public subnets."
  }
}

variable "alb_security_group_id" {
  description = "Security Group ID attached to the ALB"
  type        = string
}

variable "target_port" {
  description = "Port used by application instances"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "HTTP path used for target health checks"
  type        = string
  default     = "/"
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
