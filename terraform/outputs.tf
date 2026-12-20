# VPC ID
output "vpc_id" {
  value = aws_vpc.three_tier_vpc.id
}

# Application Load Balancer DNS
output "alb_dns_name" {
  value = aws_lb.three_tier_alb.dns_name
}

# Aurora Database Endpoint
output "aurora_endpoint" {
  value = aws_rds_cluster.three_tier_aurora.endpoint
}

# Auto Scaling Group Name
output "autoscaling_group_name" {
  value = aws_autoscaling_group.app_asg.name
}