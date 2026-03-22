# ============================================================
# Configurações do ambiente STAGING
# ATENÇÃO: Não adicione credenciais ou segredos neste arquivo!
# ============================================================

project_name = "meu-projeto"
environment  = "staging"
aws_region   = "us-east-1"
owner        = "time-staging"

# Rede - CIDR diferente do dev para evitar conflitos
vpc_cidr             = "10.1.0.0/16"
public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
private_subnet_cidrs = ["10.1.10.0/24", "10.1.11.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]

# EC2 - instância média para staging
instance_type = "t3.small"

# Aplicação
app_port          = 8080
health_check_path = "/health"
