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