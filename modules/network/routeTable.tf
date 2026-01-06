resource "aws_route_table" "route_internet_gtw" {
  vpc_id = aws_vpc.pablo_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.int_gtw.id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_route_internet_gtw"
    },
  )
}