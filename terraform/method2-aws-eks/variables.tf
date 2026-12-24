variable "aws_region" {
  description = "AWS region for VPC and EKS cluster"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "Name prefix for VPC and EKS cluster"
  type        = string
  default     = "cap02-fintech-java"
}
