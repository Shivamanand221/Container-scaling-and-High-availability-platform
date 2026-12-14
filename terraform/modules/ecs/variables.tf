variable "project_name" {
  type = string
}

variable "primary_execution_role_arn" {
  type = string
}

variable "primary_task_role_arn" {
  type = string
}

variable "standby_execution_role_arn" {
  type = string
}

variable "standby_task_role_arn" {
  type = string
}

variable "postgres_image" {
  type = string
}

variable "postgres_password_secret_arn" {
  type = string
}

variable "primary_log_group_name" {
  type = string
}

variable "standby_log_group_name" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "postgres_security_group_id" {
  type = string
}

variable "capacity_provider_name" {
  type = string
}