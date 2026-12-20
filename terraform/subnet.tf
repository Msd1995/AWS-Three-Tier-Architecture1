# Public Subnet 1 - Web Tier
resource "aws_subnet" "public_subnet_1" {
  vpc_id                  = aws_vpc.three_tier_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet-1"
    Tier = "Web"
  }
}

# Public Subnet 2 - Web Tier
resource "aws_subnet" "public_subnet_2" {
  vpc_id                  = aws_vpc.three_tier_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-Subnet-2"
    Tier = "Web"
  }
}

# Private Subnet 1 - Application Tier
resource "aws_subnet" "private_app_subnet_1" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Private-App-Subnet-1"
    Tier = "Application"
  }
}

# Private Subnet 2 - Application Tier
resource "aws_subnet" "private_app_subnet_2" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = "10.0.12.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Private-App-Subnet-2"
    Tier = "Application"
  }
}

# Private Subnet 1 - Database Tier
resource "aws_subnet" "private_db_subnet_1" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = "10.0.21.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "Private-DB-Subnet-1"
    Tier = "Database"
  }
}

# Private Subnet 2 - Database Tier
resource "aws_subnet" "private_db_subnet_2" {
  vpc_id            = aws_vpc.three_tier_vpc.id
  cidr_block        = "10.0.22.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "Private-DB-Subnet-2"
    Tier = "Database"
  }
}