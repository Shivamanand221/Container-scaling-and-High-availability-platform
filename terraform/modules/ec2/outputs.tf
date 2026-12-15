output "aws_launch_template_id" {
  value = aws_launch_template.this.id
}

output "aws_launch_template_arn" {
  value = aws_launch_template.this.arn
}

output "aws_autoscaling_group_name" {
  value = aws_autoscaling_group.this.name
}

output "aws_autoscaling_group_arn" {
  value = aws_autoscaling_group.this.arn
}

output "aws_ecs_capacity_provider_name" {
  value = aws_ecs_capacity_provider.this.name
}

output "aws_ecs_capacity_provider_arn" {
  value = aws_ecs_capacity_provider.this.arn
}