# Cluster Outputs

output "ecs_cluster_id" {
  value = aws_ecs_cluster.this.id
}

output "ecs_cluster_arn" {
  value = aws_ecs_cluster.this.arn
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.this.name
}


# Primary Task Definition Outputs

output "primary_task_definition_arn" {
  value = aws_ecs_task_definition.primary.arn
}

output "primary_task_definition_family" {
  value = aws_ecs_task_definition.primary.family
}


# Standby Task Definition Outputs

output "standby_task_definition_arn" {
  value = aws_ecs_task_definition.standby.arn
}

output "standby_task_definition_family" {
  value = aws_ecs_task_definition.standby.family
}


# Primary Service Outputs

output "primary_service_name" {
  value = aws_ecs_service.primary.name
}

output "primary_service_id" {
  value = aws_ecs_service.primary.id
}


# Standby Service Outputs

output "standby_service_name" {
  value = aws_ecs_service.standby.name
}

output "standby_service_id" {
  value = aws_ecs_service.standby.id
}