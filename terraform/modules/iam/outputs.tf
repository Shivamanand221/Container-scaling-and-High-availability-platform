output "ecs_instance_role_arn" {
  value = aws_iam_role.ecs_role.arn
}

output "ecs_instance_role_name" {
  value = aws_iam_role.ecs_role.name
}

output "ecs_instance_profile_name" {
  value = aws_iam_instance_profile.ecs_profile.name
}

output "ecs_instance_profile_arn" {
  value = aws_iam_instance_profile.ecs_profile.arn
}

output "task_execution_role_arn" {
  value = aws_iam_role.task_execution_role.arn
}

output "primary_task_role_arn" {
  value = aws_iam_role.primary_task_role.arn
}

output "standby_task_role_arn" {
  value = aws_iam_role.standby_task_role.arn
}