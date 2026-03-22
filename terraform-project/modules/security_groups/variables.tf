variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente de deploy"
  type        = string
}

variable "vpc_id" {
  description = "ID da VPC onde os security groups serão criados"
  type        = string
}

variable "app_port" {
  description = "Porta da aplicação nas instâncias EC2"
  type        = number
  default     = 8080
}

variable "enable_ssh" {
  description = "Habilitar acesso SSH nas instâncias EC2"
  type        = bool
  default     = false
}

variable "ssh_allowed_cidrs" {
  description = "CIDRs permitidos para acesso SSH"
  type        = list(string)
  default     = []
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos"
  type        = map(string)
  default     = {}
}
