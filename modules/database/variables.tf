
variable "project_name" {
  description = "Project name"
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

variable "db_subnet_ids" {
  description = "Private database subnet IDs"
  type        = list(string)

  validation {
    condition     = length(var.db_subnet_ids) >= 2
    error_message = "At least two database subnets are required."
  }
}

variable "database_security_group_id" {
  description = "Database security group ID"
  type        = string
}

variable "db_name" {
  description = "Initial PostgreSQL database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Master username"
  type        = string
  default     = "dbadmin"
}

variable "db_password" {
  description = "Master password"
  type        = string
  sensitive   = true

  validation {
    condition = (
      length(var.db_password) >= 8 &&
      length(var.db_password) <= 128 &&
      !can(regex("[/@\" ]", var.db_password))
    )
    error_message = "Password must be 8-128 characters and cannot contain /, @, double quotes, or spaces."
  }
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
  default     = 20
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
