resource "aws_subnet" "public_3" {
  vpc_id     = aws_vpc.pablo_vpc.id
  cidr_block = "10.0.3.0/24"

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_public_3"
    },
  )
}

resource "aws_route_table_association" "route_public_3" {
  subnet_id      = aws_subnet.public_3.id
  route_table_id = aws_route_table.route_internet_gtw.id
}

