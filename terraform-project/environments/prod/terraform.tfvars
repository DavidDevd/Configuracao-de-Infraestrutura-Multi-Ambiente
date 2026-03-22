# ============================================================
# Configurações do ambiente PROD
# ATENÇÃO: Não adicione credenciais ou segredos neste arquivo!
# certificate_arn e secrets devem ser passados via env vars:
#   export TF_VAR_certificate_arn="arn:aws:acm:..."
#   export TF_VAR_secrets_manager_secret_name="meu-projeto/prod/app"
# ============================================================

project_name = "meu-projeto"
environment  = "prod"
aws_region   = "us-east-1"
owner        = "time-plataforma"
cost_center  = "producao-001"

# Rede - 3 AZs para alta disponibilidade em prod
vpc_cidr             = "10.2.0.0/16"
public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
private_subnet_cidrs = ["10.2.10.0/24", "10.2.11.0/24", "10.2.12.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b", "us-east-1c"]

# EC2 - instância maior para prod
instance_type = "t3.medium"

# Auto Scaling - alta disponibilidade
asg_min_size         = 2
asg_max_size         = 10
asg_desired_capacity = 3

# Aplicação
app_port          = 8080
health_check_path = "/health"

# Logs
logs_bucket = "meu-projeto-alb-logs-prod"
