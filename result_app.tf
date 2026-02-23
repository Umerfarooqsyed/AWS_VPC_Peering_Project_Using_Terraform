#RESULT APP VPC
resource "aws_vpc" "result_app_vpc" {
  cidr_block           = var.result_app_vpc_cidr
  provider             = aws.result_app
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "result_app_vpc_${var.result_app_region}"
  }
}

resource "aws_subnet" "result_app_public_subnet" {
  vpc_id                  = aws_vpc.result_app_vpc.id
  cidr_block              = var.result_app_public_subnet_cidr
  provider                = aws.result_app
  availability_zone       = data.aws_availability_zones.result_app.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "result_app_public_subnet"
  }
}


resource "aws_internet_gateway" "result_app_igw" {
  provider = aws.result_app
  vpc_id   = aws_vpc.result_app_vpc.id

  tags = {
    Name = "result_app_igw"
  }
}


resource "aws_route_table" "result_app_rt" {
  provider = aws.result_app
  vpc_id   = aws_vpc.result_app_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.result_app_igw.id
  }

  route {
    cidr_block                = var.vote_app_vpc_cidr
    vpc_peering_connection_id = aws_vpc_peering_connection.vpc_peering_requester.id
  }

  tags = {
    Name = "result_app_rt"
  }
}

resource "aws_route_table_association" "result_app_rta" {
  provider       = aws.result_app
  subnet_id      = aws_subnet.result_app_public_subnet.id
  route_table_id = aws_route_table.result_app_rt.id

}


# SECURITY GROUP



resource "aws_security_group" "result_app_sg" {
  name     = "result_app_sg"
  provider = aws.result_app

  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.result_app_vpc.id

  tags = {
    Name = "result_app_sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "result_app_allow_port_443" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
  provider          = aws.result_app
}

resource "aws_vpc_security_group_ingress_rule" "result_app_allow_port_80" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  provider          = aws.result_app
}

resource "aws_vpc_security_group_ingress_rule" "result_app_allow_port_22" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  provider          = aws.result_app
}


resource "aws_vpc_security_group_ingress_rule" "result_app_icmp" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = aws_vpc.vote_app_vpc.cidr_block
  from_port         = -1
  ip_protocol       = "icmp"
  to_port           = -1
  provider          = aws.result_app
}

resource "aws_vpc_security_group_ingress_rule" "result_app_allow_port_65535" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = aws_vpc.result_app_vpc.cidr_block
  from_port         = 0
  ip_protocol       = "tcp"
  to_port           = 65535
  provider          = aws.result_app
}

resource "aws_vpc_security_group_egress_rule" "result_app_allow_all_outbound_traffic" {
  security_group_id = aws_security_group.result_app_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
  provider          = aws.result_app
}



# EC2 SERVER


resource "aws_instance" "result_app_instance" {
  provider               = aws.result_app
  ami                    = var.result_app_ami
  instance_type          = var.result_app_instance_type
  subnet_id              = aws_subnet.result_app_public_subnet.id
  vpc_security_group_ids = [aws_security_group.result_app_sg.id]
  key_name               = var.result_app_key_pair
  user_data              = local.result_app_data

  tags = {
    Name = "result_app_instance"
  }

  depends_on = [aws_vpc_peering_connection_accepter.vpc_peering_accepter]
}