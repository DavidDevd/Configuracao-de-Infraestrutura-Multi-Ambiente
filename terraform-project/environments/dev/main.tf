terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Backend remoto para estado compartilhado
  backend "s3" {
    bucket         = "meu-projeto-terraform-state"
    key            = "dev/terraform.tfstate"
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
  enable_nat_gateway   = false # Dev: sem NAT Gateway para economizar custos
  common_tags          = local.common_tags
}

module "security_groups" {
  source = "../../modules/security_groups"

  project_name      = var.project_name
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  app_port          = var.app_port
  enable_ssh        = true # Dev: SSH habilitado para debugging
  ssh_allowed_cidrs = var.developer_cidrs
  common_tags       = local.common_tags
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
  enable_deletion_protection = false # Dev: pode ser destruído livremente
  common_tags                = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  project_name               = var.project_name
  environment                = var.environment
  instance_type              = var.instance_type # t3.micro para dev
  private_subnet_ids         = module.vpc.private_subnet_ids
  security_group_id          = module.security_groups.ec2_sg_id
  target_group_arns          = [module.alb.target_group_arn]
  asg_min_size               = 1
  asg_max_size               = 2
  asg_desired_capacity       = 1
  app_port                   = var.app_port
  log_level                  = "DEBUG" # Dev: logs detalhados
  root_volume_size           = 20
  enable_detailed_monitoring = false # Dev: sem custo extra de monitoramento
  cpu_scale_up_threshold     = 80
  cpu_scale_down_threshold   = 20
  secrets_manager_secret_name = var.secrets_manager_secret_name
  common_tags                = local.common_tags
}
