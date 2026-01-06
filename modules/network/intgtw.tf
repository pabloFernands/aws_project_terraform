resource "aws_internet_gateway" "int_gtw" {
  vpc_id = aws_vpc.pablo_vpc.id

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_VPC"
    },
  )

}