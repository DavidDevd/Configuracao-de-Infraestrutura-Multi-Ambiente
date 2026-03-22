variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente de deploy"
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs das subnets públicas para o ALB"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ID do Security Group do ALB"
  type        = string
}

variable "app_port" {
  description = "Porta da aplicação no backend"
  type        = number
  default     = 8080
}

variable "health_check_path" {
  description = "Caminho para o health check"
  type        = string
  default     = "/health"
}

variable "certificate_arn" {
  description = "ARN do certificado ACM para HTTPS (deixe vazio para HTTP apenas)"
  type        = string
  default     = ""
}

variable "enable_deletion_protection" {
  description = "Proteger ALB contra exclusão acidental"
  type        = bool
  default     = false
}

variable "access_logs_bucket" {
  description = "Nome do bucket S3 para access logs do ALB"
  type        = string
  default     = ""
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos"
  type        = map(string)
  default     = {}
}
