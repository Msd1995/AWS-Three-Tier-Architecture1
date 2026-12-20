# Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "ThreeTier-NAT-EIP"
  }
}

# NAT Gateway
resource "aws_nat_gateway" "three_tier_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet_1.id

  tags = {
    Name        = "ThreeTier-NAT-Gateway"
    Environment = "Dev"
  }

  depends_on = [aws_internet_gateway.three_tier_igw]
}