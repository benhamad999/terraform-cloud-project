
variable "project_name" {
  description = "Name of the project"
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

variable "ami_id" {
  description = "Custom AMI ID with Nginx pre-installed"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_subnet_ids" {
  description = "Private application subnet IDs"
  type        = list(string)

  validation {
    condition     = length(var.app_subnet_ids) == 2
    error_message = "Exactly two application subnets are required."
  }
}

variable "app_security_group_id" {
  description = "Application security group ID"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN"
  type        = string
}

variable "min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 4
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
