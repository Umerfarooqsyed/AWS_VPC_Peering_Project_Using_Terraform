resource "aws_vpc_peering_connection" "vpc_peering_requester" {
  provider    = aws.vote_app
  vpc_id      = aws_vpc.vote_app_vpc.id
  peer_vpc_id = aws_vpc.result_app_vpc.id
  peer_region = var.result_app_region
  auto_accept = false


  tags = {
    Name = "vpc_peering_requester"
    Side = "requester"
  }

}


resource "aws_vpc_peering_connection_accepter" "vpc_peering_accepter" {
  provider                  = aws.result_app
  vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_requester.id
  auto_accept               = true

  tags = {
    Name = "vpc_peering_accepter"
    Side = "Accepter"
  }
}