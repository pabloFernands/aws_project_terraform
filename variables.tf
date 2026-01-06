variable "project_name_tag" {
  description = "Default resource tags"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "tags" {
  default     = {}
  description = "Default resource tags"
  type        = map(string)
}
