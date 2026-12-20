# AWS Three-Tier Web Application Architecture

## Project Overview

This project demonstrates the design and infrastructure automation of a highly available AWS Three-Tier Web Application Architecture using Terraform.

The architecture separates the Web, Application, and Database layers to improve security, scalability, and maintainability.

## Architecture Components

### 1. Web Tier
- Application Load Balancer (ALB)
- Two Public Subnets
- Internet Gateway

### 2. Application Tier
- Amazon EC2
- Auto Scaling Group
- Two Private Application Subnets
- NAT Gateway for outbound internet access

### 3. Database Tier
- Amazon Aurora MySQL
- Two Isolated Private Database Subnets
- Database Security Group

## Network Architecture

| Component | CIDR / Configuration |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private App Subnet 1 | 10.0.11.0/24 |
| Private App Subnet 2 | 10.0.12.0/24 |
| Private DB Subnet 1 | 10.0.21.0/24 |
| Private DB Subnet 2 | 10.0.22.0/24 |
| AWS Region | us-east-1 |

## Security Features

- Application Load Balancer accepts HTTP traffic.
- Application instances accept traffic only from the ALB Security Group.
- Database accepts MySQL traffic only from the Application Security Group.
- Database instances are not publicly accessible.
- Database subnets do not have a direct internet route.
- Storage encryption is enabled for Aurora.

## Terraform Resources

- VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
- Security Groups
- Application Load Balancer
- EC2 Launch Template
- Auto Scaling Group
- Amazon Aurora MySQL
- DB Subnet Group

## Project Structure

```text
AWS-Three-Tier-Architecture/
│
├── terraform/
│   ├── provider.tf
│   ├── vpc.tf
│   ├── subnet.tf
│   ├── igw.tf
│   ├── nat.tf
│   ├── route-table.tf
│   ├── security-groups.tf
│   ├── alb.tf
│   ├── ec2-autoscaling.tf
│   ├── rds.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .gitignore
│
└── README.md
```

## Tools & Technologies

- Amazon Web Services (AWS)
- Terraform
- Infrastructure as Code (IaC)
- Amazon VPC
- EC2
- Application Load Balancer
- Auto Scaling
- Amazon Aurora MySQL

## Deployment Status

Infrastructure configuration is prepared using Terraform.

The project has been validated and its Terraform execution plan reviewed. Live AWS deployment has not been performed.

## Learning Outcomes

- Designing a Three-Tier AWS Architecture.
- Creating public and private subnets.
- Configuring route tables and gateways.
- Implementing Security Group-based access control.
- Configuring an Application Load Balancer.
- Automating EC2 Auto Scaling.
- Configuring Amazon Aurora MySQL.
- Managing AWS infrastructure using Terraform.

## Important Note

AWS resources such as NAT Gateway, Application Load Balancer, EC2, and Aurora may incur charges.

Do not deploy without reviewing the estimated AWS costs.

---

**Project:** AWS Three-Tier Web Application Architecture  
**Infrastructure as Code:** Terraform
```