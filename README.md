# Terraform AWS Intermediate Project

## Project Overview
This project demonstrates infrastructure automation on AWS using Terraform.

The architecture is designed for high availability across two Availability Zones, with an internet-facing Application Load Balancer distributing traffic to EC2 instances in private subnets.

## Technologies Used
- Terraform
- AWS
- Git & GitHub
- Linux (Ubuntu)

## AWS Services Configured
- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Application Load Balancer (ALB)
- EC2 Launch Template
- EC2 Auto Scaling Group
- AWS Systems Manager Parameter Store (AMI lookup)

## Architecture

VPC: `10.0.0.0/16`

### Public Subnets
- Public Subnet 1: `10.0.1.0/24`
- Public Subnet 2: `10.0.2.0/24`

### Private Subnets
- Private Subnet 1: `10.0.11.0/24`
- Private Subnet 2: `10.0.12.0/24`

### Application Infrastructure
- Internet-facing Application Load Balancer
- Application Load Balancer Security Group
- Application Security Group
- EC2 Launch Template
- EC2 Auto Scaling Group
- Minimum EC2 instances: 2
- Maximum EC2 instances: 4
- Desired EC2 instances: 2

### Network Design
- ALB deployed in public subnets.
- EC2 instances deployed in private subnets.
- ALB forwards HTTP traffic to application instances.
- Private subnets do not have a default route to the internet.
- NAT Gateway is intentionally excluded to avoid recurring costs.

## Terraform Concepts
- Providers and Resources
- Input Variables
- Output Values
- Data Sources
- Security Groups
- Launch Templates
- Auto Scaling Groups
- Terraform State Management
- Terraform Plan and Validate

## Project Status
Terraform configuration completed for the initial infrastructure.

AWS resources have NOT been deployed yet.

## Deployment Region
AWS US East (N. Virginia) - `us-east-1`

## Cost Management
- Review AWS costs before deployment.
- Avoid unnecessary paid resources.
- Destroy AWS resources after testing.
- No NAT Gateway is configured.
