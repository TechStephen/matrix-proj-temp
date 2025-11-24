# Create vpc
resource "aws_vpc" "my_vpc" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${data.aws_caller_identity.current.id}-${data.aws_region.current.name}-MyVPC"
  }
}

# Create public subnet
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.subnet_cidr[0]
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "${data.aws_caller_identity.current.id}-${data.aws_region.current.name}-PublicSubnet"
  }
}

resource "aws_subnet" "public_subnet_two" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.subnet_cidr[1]
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
  tags = {
    Name = "${data.aws_caller_identity.current.id}-${data.aws_region.current.name}-PublicSubnetTwo"
  }
}

# Create IGW
resource "aws_internet_gateway" "main_gw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "${data.aws_caller_identity.current.id}-${data.aws_region.current.name}-MainInternetGateway"
  }
}

# Create Route Table
resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "${data.aws_caller_identity.current.id}-${data.aws_region.current.name}-PublicRouteTable"
  }
}

# Create Route
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main_gw.id

  depends_on = [aws_internet_gateway.main_gw]
}

# Create RTA
resource "aws_route_table_association" "public_rta" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}
