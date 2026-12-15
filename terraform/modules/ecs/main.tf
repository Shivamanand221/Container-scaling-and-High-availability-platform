resource "aws_ecs_cluster" "this" {
  name = "postgres-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = {
    Name = "postgres-cluster"
  }
}

resource "aws_ecs_cluster_capacity_providers" "this" {
  cluster_name = aws_ecs_cluster.this.name

  capacity_providers = [
    var.capacity_provider_name
  ]

  default_capacity_provider_strategy {
    capacity_provider = var.capacity_provider_name
    weight            = 1
  }
}

resource "aws_ecs_task_definition" "task1" {

  family                   = "postgres-primary"
  network_mode             = "awsvpc"
  requires_compatibilities = ["EC2"]
  cpu                      = 512
  memory                   = 1024

  execution_role_arn = var.primary_execution_role_arn
  task_role_arn      = var.primary_task_role_arn

  container_definitions = jsonencode([
    {
      name      = "primary-task"
      image     = var.postgres_image
      essential = true

      portMappings = [
        {
          containerPort = 5432
          hostPort      = 5432
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "POSTGRES_DB"
          value = "appdb"
        },
        {
          name  = "POSTGRES_USER"
          value = "admin"
        }
      ]

      secrets = [
        {
          name      = "POSTGRES_PASSWORD"
          valueFrom = var.postgres_password_secret_arn
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = var.primary_log_group_name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "postgres-primary"
        }
      }
    }
  ])

  tags = {
    Name = "postgres-primary"
  }
}

resource "aws_ecs_task_definition" "task2" {

  family                   = "standby-postgres"
  network_mode             = "awsvpc"
  requires_compatibilities = ["EC2"]
  cpu                      = 512
  memory                   = 1024

  execution_role_arn = var.standby_execution_role_arn
  task_role_arn      = var.standby_task_role_arn

  container_definitions = jsonencode([
    {
      name      = "postgres-standby"
      image     = var.postgres_image
      essential = true

      portMappings = [
        {
          containerPort = 5432
          hostPort      = 5432
          protocol      = "tcp"
        }
      ]

      environment = [
        {
          name  = "POSTGRES_DB"
          value = "appdb"
        },
        {
          name  = "POSTGRES_USER"
          value = "admin"
        }
      ]
      secrets = [
        {
          name      = "POSTGRES_PASSWORD"
          valueFrom = var.postgres_password_secret_arn
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"

        options = {
          "awslogs-group"         = var.standby_log_group_name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "postgres-standby"
        }
      }
    }
  ])

  tags = {
    Name = "postgres-standby"
  }
}

resource "aws_ecs_service" "service1" {

  name            = "primary-service"
  cluster         = aws_ecs_cluster.this.arn
  task_definition = aws_ecs_task_definition.task1.arn

  desired_count = 1

  depends_on = [ 
    aws_ecs_cluster_capacity_providers.this,
    aws_cloudwatch_log_group.primary
  ]

  capacity_provider_strategy {
    capacity_provider = var.capacity_provider_name
    weight            = 1
  }

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.postgres_security_group_id]
    assign_public_ip = false
  }
}

resource "aws_ecs_service" "service2" {

  name            = "standby-service"
  cluster         = aws_ecs_cluster.this.arn
  task_definition = aws_ecs_task_definition.task2.arn

  desired_count = 1

  depends_on = [
    aws_ecs_cluster_capacity_providers.this,
    aws_cloudwatch_log_group.standby
  ]
  capacity_provider_strategy {
    capacity_provider = var.capacity_provider_name
    weight            = 1
  }

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.postgres_security_group_id]
    assign_public_ip = false
  }
}

resource "aws_cloudwatch_log_group" "primary" {
  name              = var.primary_log_group_name
  retention_in_days = 7
}

resource "aws_cloudwatch_log_group" "standby" {
  name              = var.standby_log_group_name
  retention_in_days = 7
}