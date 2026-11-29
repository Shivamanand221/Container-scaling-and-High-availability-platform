resource "aws_security_group" "ecs" {
  name        = var.ecs_sg
  description = "Security group for ECS EC2 instances"
  vpc_id      = var.vpc_id

  egress {
    description = "HTTP Outbound"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = var.ecs_sg
    Project = var.project_name
  }
}

resource "aws_security_group" "postgres" {
  name        = var.postgres_sg
  description = "Security group for PostgreSQL tasks"
  vpc_id      = var.vpc_id

  ingress {
    description = "PostgreSQL replication"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    self        = true
  }

  egress {
    description = "All Outbound Traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = var.postgres_sg
    Project = var.project_name
  }
}