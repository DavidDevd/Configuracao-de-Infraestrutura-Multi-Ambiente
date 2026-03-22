variable "project_name" {
  type    = string
  default = "meu-projeto"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "owner" {
  type    = string
  default = "time-plataforma"
}

variable "cost_center" {
  description = "Centro de custo para billing"
  type        = string
  default     = "producao-001"
}

variable "vpc_cidr" {
  type    = string
  default = "10.2.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.2.1.0/24", "10.2.2.0/24", "10.2.3.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.2.10.0/24", "10.2.11.0/24", "10.2.12.0/24"]
}

variable "availability_zones" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "asg_min_size" {
  description = "Mínimo de instâncias em prod"
  type        = number
  default     = 2
}

variable "asg_max_size" {
  description = "Máximo de instâncias em prod"
  type        = number
  default     = 10
}

variable "asg_desired_capacity" {
  description = "Capacidade desejada em prod"
  type        = number
  default     = 3
}

variable "app_port" {
  type    = number
  default = 8080
}

variable "health_check_path" {
  type    = string
  default = "/health"
}

variable "certificate_arn" {
  description = "ARN do certificado ACM para HTTPS (obrigatório em prod)"
  type        = string
  # Sem default: obrigatório informar em prod
}

variable "logs_bucket" {
  description = "Bucket S3 para access logs do ALB"
  type        = string
  default     = ""
}

variable "secrets_manager_secret_name" {
  type      = string
  default   = ""
  sensitive = true
}
