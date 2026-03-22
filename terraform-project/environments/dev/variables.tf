variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "meu-projeto"
}

variable "environment" {
  description = "Ambiente de deploy"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "owner" {
  description = "Responsável pelo ambiente"
  type        = string
  default     = "time-dev"
}

variable "vpc_cidr" {
  description = "CIDR da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDRs das subnets públicas"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs das subnets privadas"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "availability_zones" {
  description = "Zonas de disponibilidade"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t3.micro"
}

variable "app_port" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
}

variable "health_check_path" {
  description = "Caminho para health check"
  type        = string
  default     = "/health"
}

variable "developer_cidrs" {
  description = "CIDRs dos desenvolvedores para acesso SSH"
  type        = list(string)
  default     = []
  sensitive   = true
}

variable "secrets_manager_secret_name" {
  description = "Nome do secret no AWS Secrets Manager"
  type        = string
  default     = ""
  sensitive   = true
}
