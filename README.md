# Terraform AWS Intermediate Project

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform
to provision and manage AWS infrastructure through reusable modules.

The architecture is designed for high availability across two Availability
Zones. An internet-facing Application Load Balancer distributes HTTP traffic
to EC2 instances running in private subnets.

The project follows a modular Terraform approach to make infrastructure
reusable, maintainable, and easier to manage.

## Technologies Used

- Terraform
- AWS Cloud
- Git & GitHub
- Linux (Ubuntu)

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
- Security Groups
- Application Load Balancer (ALB)
- EC2 Launch Template
- EC2 Auto Scaling Group
- AWS Systems Manager Parameter Store

## AWS Architecture

### VPC Configuration

- VPC CIDR: `10.0.0.0/16`
- AWS Region: `us-east-1`
- Availability Zones: `us-east-1a`, `us-east-1b`

### Public Subnets

- Public Subnet 1: `10.0.1.0/24`
- Public Subnet 2: `10.0.2.0/24`

### Private Subnets

- Private Subnet 1: `10.0.11.0/24`
- Private Subnet 2: `10.0.12.0/24`

### Network Infrastructure

- Internet Gateway attached to the VPC.
- Public route table routes internet traffic through the Internet Gateway.
- NAT Gateway deployed in a public subnet.
- Elastic IP associated with the NAT Gateway.
- Private route table routes outbound internet traffic through NAT Gateway.

### Application Infrastructure

- Internet-facing Application Load Balancer.
- ALB deployed across public subnets.
- EC2 instances deployed in private subnets.
- Application Security Group allows HTTP traffic from the ALB.
- ALB forwards HTTP traffic to the target group.
- Target group performs HTTP health checks on `/`.
- EC2 Launch Template uses Amazon Linux 2023.
- EC2 instances use `t3.micro`.
- Auto Scaling Group manages application instances.

### Auto Scaling Configuration

- Minimum instances: 2
- Desired instances: 2
- Maximum instances: 4
- Health check type: ELB

## Terraform Module Structure

```text
.
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── versions.tf
├── locals.tf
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

```
## Terraform Modules

### VPC Module
- Creates VPC, public and private subnets.
- Configures Internet Gateway and route tables.
- Creates NAT Gateway and Elastic IP.
- Configures subnet route table associations.

### ALB Module
- Creates ALB Security Group.
- Creates internet-facing Application Load Balancer.
- Creates target group and HTTP listener.
- Configures HTTP health checks.

### EC2 Module
- Retrieves Amazon Linux 2023 AMI using SSM.
- Creates application Security Group.
- Creates EC2 Launch Template.
- Configures application startup using user data.
- Creates Auto Scaling Group.
- Attaches the target group to the Auto Scaling Group.

### Root Module
Connects reusable modules through variables, outputs,
dependencies, and common resource tags.

## Terraform Concepts Implemented

- Providers and Resources
- Input Variables and Outputs
- Local Values
- Data Sources
- Reusable Modules
- Module Dependencies
- Security Groups
- Launch Templates
- Auto Scaling Groups
- Terraform State Management
- Terraform Init, Format and Validate
- Terraform Plan, Apply and Destroy

## Terraform Workflow

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```

## Deployment and Verification

The following workflow was completed successfully:

- Terraform initialization completed.
- Terraform formatting completed.
- Terraform validation passed.
- Execution plan generated successfully.
- AWS infrastructure deployment completed.
- Terraform-managed AWS resources successfully destroyed.

### Verified Terraform Plan

```text
Plan: 23 to add, 0 to change, 0 to destroy.
```

### Verified Terraform Destroy

```text
Destroy complete! Resources: 23 destroyed.
```

## Resource Tagging

Common tags are managed using Terraform local values.

```hcl
common_tags = {
  Environment = "dev"
  ManagedBy   = "Terraform"
  Project     = "terraform-intermediate"
}
```

## Cost Management

AWS resources such as NAT Gateway, ALB, EC2 instances and public IPv4
addresses may generate charges.

- Deploy resources only when required.
- Destroy infrastructure after testing.
- Check AWS for remaining resources.
- Review AWS billing regularly.

## Project Status

| Component | Status |
|---|---|
| VPC Module | Completed |
| ALB Module | Completed |
| EC2 Module | Completed |
| Root Module | Completed |
| Common Resource Tagging | Completed |
| Terraform Formatting | Passed |
| Terraform Validation | Passed |
| Terraform Plan | Verified |
| AWS Deployment | Completed |
| Terraform Destroy | Completed |
| Documentation | Completed |

**Current AWS Infrastructure Status:** The 23 resources managed by
this Terraform configuration were successfully destroyed.

## Future Enhancements

- Remote state management using Amazon S3.
- Terraform integration with CI/CD pipelines.
- Integration with the E-commerce DevOps project.
- Automation of infrastructure creation and cleanup.

---

**Project:** Terraform AWS Intermediate
**Cloud Provider:** Amazon Web Services
**Infrastructure as Code:** Terraform
**AWS Region:** `us-east-1`
