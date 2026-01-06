resource "aws_vpc" "pablo_vpc" {
  cidr_block       = var.vpc_cidr_block
  instance_tenancy = "default"
  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_VPC"
    },
  )
}