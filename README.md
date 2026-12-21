# Terraform AWS Intermediate Project

## Project Overview
Infrastructure automation on AWS using Terraform.
This project demonstrates a highly available AWS network architecture
across two Availability Zones.

## Technologies Used
- Terraform
- AWS
- Git & GitHub
- Linux (Ubuntu)

## AWS Services
- VPC
- Availability Zones
- Public Subnets
- Private Subnets
- Internet Gateway
- Route Tables


## Architecture

VPC (10.0.0.0/16)

### Configured
- Public Subnet 1 (10.0.1.0/24)
- Public Subnet 2 (10.0.2.0/24)
- Private Subnet 1 (10.0.11.0/24)

### Planned
- Private Subnet 2 (10.0.12.0/24)
- Private Route Tables
- Application Infrastructure

## Terraform Concepts
- Providers
- Resources
- Data Sources
- Variables
- Outputs
- State Management

## Project Status
In Progress

## Deployment Region
AWS US East (N. Virginia) - us-east-1

## Cost Management
AWS resources will be deployed only after reviewing the
estimated costs. Unnecessary resources will be destroyed after testing.
