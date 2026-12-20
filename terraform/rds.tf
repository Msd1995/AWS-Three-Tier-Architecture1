# RDS DB Subnet Group
resource "aws_db_subnet_group" "three_tier_db_subnet" {
  name = "three-tier-db-subnet"

  subnet_ids = [
    aws_subnet.private_db_subnet_1.id,
    aws_subnet.private_db_subnet_2.id
  ]

  tags = {
    Name = "ThreeTier-DB-Subnet-Group"
  }
}

# Aurora MySQL Cluster
resource "aws_rds_cluster" "three_tier_aurora" {
  cluster_identifier = "three-tier-aurora-cluster"

  engine = "aurora-mysql"

  database_name   = "threetierdb"
  master_username = "admin"
  master_password = var.db_password

  db_subnet_group_name   = aws_db_subnet_group.three_tier_db_subnet.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  storage_encrypted = true

  backup_retention_period = 1

  skip_final_snapshot = true

  tags = {
    Name        = "ThreeTier-Aurora-Cluster"
    Environment = "Dev"
  }
}

# Aurora DB Instance
resource "aws_rds_cluster_instance" "aurora_instance" {
  identifier         = "three-tier-aurora-instance"
  cluster_identifier = aws_rds_cluster.three_tier_aurora.id

  instance_class = "db.t3.medium"
  engine         = aws_rds_cluster.three_tier_aurora.engine

  publicly_accessible = false
}