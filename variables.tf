variable "aws_region" {
  description = "LocalStack emulated AWS region."
  type        = string
  default     = "us-east-1"
}

variable "localstack_endpoint" {
  description = "LocalStack endpoint; do not set this to a real AWS endpoint."
  type        = string
  default     = "http://localhost:4566"

  validation {
    condition     = can(regex("^https?://(localhost|127\\.0\\.0\\.1)(:[0-9]+)?$", var.localstack_endpoint))
    error_message = "For cost-free local testing, localstack_endpoint must point to localhost or 127.0.0.1."
  }
}

variable "ami_id" {
  description = "Ubuntu AMI available in the LocalStack EC2 emulator."
  type        = string
  default     = "ami-df5de72bdb3b"
}

variable "instance_type" {
  description = "Emulated EC2 instance type."
  type        = string
  default     = "t2.micro"
}
