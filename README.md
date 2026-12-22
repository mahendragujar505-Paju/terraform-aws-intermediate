# Terraform AWS Intermediate Project

## Project Overview

This project demonstrates AWS infrastructure automation using Terraform
and reusable modules.

The architecture is designed for high availability across two Availability
Zones, with an internet-facing Application Load Balancer distributing
traffic to EC2 instances in private subnets.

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

VPC CIDR: `10.0.0.0/16`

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

- ALB is configured in public subnets.
- EC2 instances are configured in private subnets.
- ALB forwards HTTP traffic to application instances.
- Private subnets do not have a default route to the internet.
- NAT Gateway is intentionally excluded to avoid recurring costs.

## Terraform Module Structure


    .
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── provider.tf
    ├── versions.tf
    ├── README.md
    └── modules
        ├── vpc
        │   ├── main.tf
        │   ├── variables.tf
        │   └── outputs.tf
        ├── alb
        │   ├── main.tf
        │   ├── variables.tf
        │   └── outputs.tf
        └── ec2
            ├── main.tf
            ├── variables.tf
            └── outputs.tf

### VPC Module

Manages the VPC, public and private subnets, internet gateway,
route tables and route table associations.

### ALB Module

Manages the Application Load Balancer, security group,
target group and HTTP listener.

### EC2 Module

Manages the application security group, EC2 launch template
and Auto Scaling Group.

### Root Module

Connects the reusable modules using input variables and outputs.

## Terraform Concepts

- Providers and Resources
- Input Variables
- Output Values
- Data Sources
- Reusable Modules
- Module Dependencies
- Security Groups
- Launch Templates
- Auto Scaling Groups
- Terraform State Management
- Terraform Plan and Validate

## Terraform Workflow

### 1. Initialize Terraform

    terraform init

### 2. Format Configuration

    terraform fmt -recursive

### 3. Validate Configuration

    terraform validate

### 4. Review Execution Plan

    terraform plan

## Verified Plan Result

    Plan: 20 to add, 0 to change, 0 to destroy.

## Project Status

- VPC module completed.
- ALB module completed.
- EC2 module completed.
- Terraform validation passed.
- Terraform execution plan verified.
- AWS resources have NOT been deployed.

## AWS Region

US East (N. Virginia) - `us-east-1`

## Cost Management

This project is currently maintained as a plan-only learning project.

- Do not run `terraform apply` during the current learning phase.
- No NAT Gateway is configured.
- Review AWS costs before any future deployment.
- If resources are deployed in the future, remove them after testing.
