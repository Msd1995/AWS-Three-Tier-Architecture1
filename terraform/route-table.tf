# Public Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.three_tier_igw.id
  }

  tags = {
    Name = "ThreeTier-Public-RT"
  }
}

# Public Subnet Associations
resource "aws_route_table_association" "public_assoc_1" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

# Application Private Route Table
resource "aws_route_table" "app_private_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.three_tier_nat.id
  }

  tags = {
    Name = "ThreeTier-App-Private-RT"
  }
}

# Application Subnet Associations
resource "aws_route_table_association" "app_assoc_1" {
  subnet_id      = aws_subnet.private_app_subnet_1.id
  route_table_id = aws_route_table.app_private_rt.id
}

resource "aws_route_table_association" "app_assoc_2" {
  subnet_id      = aws_subnet.private_app_subnet_2.id
  route_table_id = aws_route_table.app_private_rt.id
}

# Database Isolated Route Table
resource "aws_route_table" "db_private_rt" {
  vpc_id = aws_vpc.three_tier_vpc.id

  tags = {
    Name = "ThreeTier-DB-Isolated-RT"
  }
}

# Database Subnet Associations
resource "aws_route_table_association" "db_assoc_1" {
  subnet_id      = aws_subnet.private_db_subnet_1.id
  route_table_id = aws_route_table.db_private_rt.id
}

resource "aws_route_table_association" "db_assoc_2" {
  subnet_id      = aws_subnet.private_db_subnet_2.id
  route_table_id = aws_route_table.db_private_rt.id
}