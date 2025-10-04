############################################
# Data Sources
############################################

data "aws_region" "current" {}
data "aws_caller_identity" "current" {}

############################################
# Local Variables
############################################

locals {
  tags = merge(var.tags, {
    Name        = var.name_prefix
    Environment = "dev"
  })
}

############################################
# ECS Cluster
############################################

resource "aws_ecs_cluster" "this" {
  name = var.cluster_name

  configuration {
    execute_command_configuration {
      logging = var.enable_execute_command ? "DEFAULT" : "NONE"
    }
  }

  setting {
    name  = "containerInsights"
    value = var.enable_container_insights ? "enabled" : "disabled"
  }

  tags = local.tags
}

############################################
# CloudWatch Log Group
############################################

resource "aws_cloudwatch_log_group" "this" {
  count             = var.enable_container_insights ? 1 : 0
  name              = "/aws/ecs/${var.cluster_name}"
  retention_in_days = var.log_retention_days

  tags = local.tags
}
