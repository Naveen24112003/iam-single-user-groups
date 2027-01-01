variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "iam_username" {
  description = "Single IAM username"
  type        = string
}

variable "group_name" {
  description = "Single IAM group name"
  type        = string
}

variable "group_policy_arn" {
  description = "AWS Managed Policy ARN attached to the group"
  type        = list(string)
}

