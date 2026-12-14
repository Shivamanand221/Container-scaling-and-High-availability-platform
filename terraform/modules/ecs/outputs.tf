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


# Primary Task Definition

output "primary_task_definition_arn" {
  value = aws_ecs_task_definition.task1.arn
}

output "primary_task_definition_family" {
  value = aws_ecs_task_definition.task1.family
}


# Standby Task Definition

output "standby_task_definition_arn" {
  value = aws_ecs_task_definition.task2.arn
}

output "standby_task_definition_family" {
  value = aws_ecs_task_definition.task2.family
}


# Primary Service

output "primary_service_name" {
  value = aws_ecs_service.service1.name
}

output "primary_service_id" {
  value = aws_ecs_service.service1.id
}


# Standby Service

output "standby_service_name" {
  value = aws_ecs_service.service2.name
}

output "standby_service_id" {
  value = aws_ecs_service.service2.id
}