terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "meu-projeto-terraform-state"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = var.owner
    CostCenter  = var.cost_center
  }
}

module "vpc" {
  source = "../../modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
  enable_nat_gateway   = true # Prod: NAT Gateway obrigatório
  common_tags          = local.common_tags
}

module "security_groups" {
  source = "../../modules/security_groups"

  project_name  = var.project_name
  environment   = var.environment
  vpc_id        = module.vpc.vpc_id
  app_port      = var.app_port
  enable_ssh    = false # Prod: acesso apenas via SSM Session Manager
  common_tags   = local.common_tags
}

module "alb" {
  source = "../../modules/alb"

  project_name               = var.project_name
  environment                = var.environment
  vpc_id                     = module.vpc.vpc_id
  public_subnet_ids          = module.vpc.public_subnet_ids
  alb_security_group_id      = module.security_groups.alb_sg_id
  app_port                   = var.app_port
  health_check_path          = var.health_check_path
  certificate_arn            = var.certificate_arn
  enable_deletion_protection = true          # Prod: protegido contra exclusão
  access_logs_bucket         = var.logs_bucket
  common_tags                = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  project_name                = var.project_name
  environment                 = var.environment
  instance_type               = var.instance_type # t3.medium ou maior para prod
  private_subnet_ids          = module.vpc.private_subnet_ids
  security_group_id           = module.security_groups.ec2_sg_id
  target_group_arns           = [module.alb.target_group_arn]
  asg_min_size                = var.asg_min_size
  asg_max_size                = var.asg_max_size
  asg_desired_capacity        = var.asg_desired_capacity
  app_port                    = var.app_port
  log_level                   = "WARN" # Prod: apenas warnings e erros
  root_volume_size            = 50
  enable_detailed_monitoring  = true   # Prod: monitoramento detalhado obrigatório
  cpu_scale_up_threshold      = 60
  cpu_scale_down_threshold    = 25
  secrets_manager_secret_name = var.secrets_manager_secret_name
  common_tags                 = local.common_tags
}
