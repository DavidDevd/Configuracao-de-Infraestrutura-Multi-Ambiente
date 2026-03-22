# ============================================================
# Configurações do ambiente DEV
# ATENÇÃO: Não adicione credenciais ou segredos neste arquivo!
# Use variáveis de ambiente ou AWS Secrets Manager.
# ============================================================

project_name = "meu-projeto"
environment  = "dev"
aws_region   = "us-east-1"
owner        = "time-dev"

# Rede
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]
availability_zones   = ["us-east-1a", "us-east-1b"]

# EC2 - instância pequena para dev (menor custo)
instance_type = "t3.micro"

# Aplicação
app_port          = 8080
health_check_path = "/health"
