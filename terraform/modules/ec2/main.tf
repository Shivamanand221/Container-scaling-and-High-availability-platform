resource "aws_launch_template" "this" {

  name          = "postgres_launch_template"
  image_id      = var.ami_id
  instance_type = var.instance_type

  vpc_security_group_ids = var.security_group_ids

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  user_data = base64encode(var.user_data)

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "postgres_launch_template"
    }
  }

  monitoring {
    enabled = true
  }

  metadata_options {
    http_tokens = "required"
  }
}

resource "aws_autoscaling_group" "this" {

  name = "postgres-autoscaling-group"

  vpc_zone_identifier = var.private_subnet_ids
  max_size            = 4
  min_size            = 3
  desired_capacity    = 3

  health_check_type         = "EC2"
  health_check_grace_period = 300

  force_delete = true

  launch_template {
    id      = aws_launch_template.this.id
    version = aws_launch_template.this.latest_version
  }

  tag {
    key                 = "Name"
    value               = "postgres-ec2"
    propagate_at_launch = true
  }
}

resource "aws_ecs_capacity_provider" "this" {
  name = "postgres-capacity-provider"

  auto_scaling_group_provider {
    auto_scaling_group_arn = aws_autoscaling_group.this.arn

    managed_scaling {
      status          = "ENABLED"
      target_capacity = 80
    }

    managed_termination_protection = "DISABLED"
  }
}