resource "aws_eip" "elastic_ip" {
  domain   = "vpc"
}

resource "aws_nat_gateway" "nat_gtw" {
  allocation_id = aws_eip.elastic_ip.id
  subnet_id     = aws_subnet.private_1.id

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_nat_gtw"
    },
  )

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.int_gtw]
}