# Core variables
variable "environment" {
  description = "which env"
  type        = string
}

variable "business_context" {
  description = "business context for tagging"
  type        = string
}

# EC2 variables
variable "instance_type" {
  description = "instance type"
  type        = string
}

# Network variables
variable "cidr_block" {
  type = number
}

variable "subnet_cidr" {
  type = list(number)
}

# S3 variables

# Account assuming Variables (needed to assume cross-account roles)
variable "account_id" {
  type = string
}
