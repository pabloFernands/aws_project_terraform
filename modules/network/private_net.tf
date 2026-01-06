resource "aws_subnet" "private_1" {
  vpc_id     = aws_vpc.pablo_vpc.id
  cidr_block = "10.0.1.0/24"

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name_tag}_private_1"
    },
  )
}



# resource "aws_subnet" "private_2" {
#   vpc_id     = aws_vpc.pablo_vpc.id
#   cidr_block = "10.0.2.0/24"

#   tags = merge(
#     var.tags,
#     {
#       Name = "${var.project_name_tag}_private_2"
#     },
#   )
# }