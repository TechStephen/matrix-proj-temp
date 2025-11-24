variable "subnet_id" {
  type        = string
  description = "The ID of the subnet where the EC2 instance will be launched"
}

variable "instance_type" {
  type        = string
  description = "The type of instance to use for the EC2 instance"
}
