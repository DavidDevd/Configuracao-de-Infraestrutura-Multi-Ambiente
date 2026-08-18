# Terraform AWS Multi-Environment Infrastructure

**Reusable Infrastructure as Code for isolated dev, staging and production environments on AWS.**

Terraform · AWS · VPC · ALB · EC2 · Auto Scaling · IAM · S3 · DynamoDB

## Engineering goal

This project demonstrates how to structure AWS infrastructure so multiple environments can share reusable Terraform modules while keeping configuration and state isolated.

The focus is not only resource creation: it is **repeatability, environment separation, security boundaries and maintainable IaC structure**.

## Architecture

```mermaid
flowchart TB
    INTERNET[Internet] --> ALB[Application Load Balancer]
    ALB --> ASG[EC2 Auto Scaling Group]
    ASG --> IAM[IAM Role]
    ASG --> SSM[AWS Systems Manager]
    ASG --> CW[CloudWatch Logs / Metrics]

    TF[Terraform] --> DEV[dev]
    TF --> STG[staging]
    TF --> PROD[prod]
    DEV --> AWS[AWS Infrastructure]
    STG --> AWS
    PROD --> AWS
```

## Environment strategy

```text
Reusable Modules
      │
      ├── dev
      ├── staging
      └── prod

Each environment
  → own configuration
  → isolated state
  → environment-specific sizing
```

This structure reduces duplication while keeping changes to one environment from implicitly sharing state with another.

## What this project demonstrates

- reusable Terraform modules with clear responsibility boundaries;
- isolated `dev`, `staging` and `prod` environment folders;
- AWS VPC with public and private subnets;
- Application Load Balancer in public subnets;
- EC2 Auto Scaling Group in private subnets;
- IAM roles and AWS Systems Manager access;
- remote-state pattern using S3 and DynamoDB locking;
- environment-specific sizing;
- security groups and infrastructure configuration kept in code.

## Repository structure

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

## Infrastructure flow

```text
Terraform configuration
        ↓
Environment selection
        ↓
Reusable modules
        ↓
VPC / networking
        ↓
ALB
        ↓
EC2 Auto Scaling
        ↓
IAM + SSM + observability foundations
```

## Run an environment

Example using `dev`:

```bash
cd terraform-project/environments/dev
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

Review the plan before applying infrastructure changes.

## Security and state boundaries

- real `.tfvars` files are ignored by Git;
- only `.tfvars.example` files should be committed;
- AWS credentials must come from an AWS CLI profile, environment variables or a secret manager;
- Terraform state files must never be committed;
- remote state is designed around S3 with DynamoDB locking.

## Skills demonstrated

**Infrastructure as Code** — modular Terraform and repeatable provisioning  
**AWS** — networking, compute, load balancing, IAM and state services  
**DevOps** — multi-environment infrastructure organization  
**Operations** — Systems Manager and CloudWatch foundations

## Status

Portfolio project built to demonstrate Terraform, AWS networking, modular IaC and multi-environment infrastructure design.
