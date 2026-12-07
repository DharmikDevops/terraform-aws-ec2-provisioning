# EC2 Instance Type
variable "instance_type" {
  description = "EC2 instance type for DevOps server"
  type        = string
  default     = "m7i-flex.large"
}

# EC2 Instance Name
variable "instance_name" {
  description = "Name of DevOps EC2 instance"
  type        = string
  default     = "Traditional-DevOps-Server"
}

# AWS Key Pair
variable "key_name" {
  description = "Existing AWS EC2 key pair name"
  type        = string
}
