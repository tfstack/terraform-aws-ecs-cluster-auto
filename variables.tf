variable "cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "managed-instances"

  validation {
    condition     = !can(regex("^(aws|ecs|fargate)", lower(var.name_prefix)))
    error_message = "The name_prefix cannot start with 'aws', 'ecs', or 'fargate' as these are reserved prefixes for AWS resources."
  }
}

variable "enable_execute_command" {
  description = "Enable ECS Exec for the cluster"
  type        = bool
  default     = true
}

variable "enable_container_insights" {
  description = "Enable CloudWatch Container Insights for the cluster"
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}

variable "tags" {
  description = "A map of tags to assign to the resources"
  type        = map(string)
  default     = {}
}
