# Terraform AWS Multi-Environment Infrastructure

Infrastructure as Code project for provisioning isolated AWS environments for a web application using reusable Terraform modules.

This repository demonstrates a practical DevOps workflow with separate `dev`, `staging`, and `prod` environments, remote state, VPC networking, load balancing, Auto Scaling, IAM roles, and security groups.

## What This Project Shows

- Terraform modules with clear responsibility boundaries
- Separate environment folders for safer state isolation
- AWS VPC with public and private subnets
- Application Load Balancer in public subnets
- EC2 Auto Scaling Group in private subnets
- IAM roles for instances and AWS Systems Manager access
- Remote state pattern with S3 and DynamoDB locking
- Environment-specific sizing for dev, staging, and prod

## Architecture

```text
Internet
  |
  v
Application Load Balancer
  |
  v
EC2 Auto Scaling Group
  |
  +-- IAM Role
  +-- AWS Systems Manager
  +-- CloudWatch Logs and Metrics
```

## Repository Structure

```text
terraform-project/
  environments/
    dev/
    staging/
    prod/
  modules/
    alb/
    ec2/
    security_groups/
    vpc/
```

## How To Use

Create a values file from the example for the environment you want to test:

```bash
cd terraform-project/environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

## Security Notes

- Real `.tfvars` files are ignored by Git.
- Only `.tfvars.example` files should be committed.
- Credentials must come from the AWS CLI profile, environment variables, or a secret manager.
- Terraform state files must never be committed.

## Status

Portfolio project created to demonstrate Terraform, AWS networking, modular IaC, and multi-environment infrastructure design.

