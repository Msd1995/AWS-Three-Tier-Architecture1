# Application Load Balancer Security Group
resource "aws_security_group" "alb_sg" {
  name        = "ThreeTier-ALB-SG"
  description = "Allow HTTP traffic from internet"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ThreeTier-ALB-SG"
  }
}

# Application EC2 Security Group
resource "aws_security_group" "app_sg" {
  name        = "ThreeTier-APP-SG"
  description = "Allow traffic from ALB"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description     = "Allow traffic from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ThreeTier-APP-SG"
  }
}

# Database Security Group
resource "aws_security_group" "db_sg" {
  name        = "ThreeTier-DB-SG"
  description = "Allow MySQL traffic from application tier"
  vpc_id      = aws_vpc.three_tier_vpc.id

  ingress {
    description     = "Allow MySQL from APP"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ThreeTier-DB-SG"
  }
}