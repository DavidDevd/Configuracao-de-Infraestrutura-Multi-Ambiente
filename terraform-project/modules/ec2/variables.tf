variable "project_name" {
  description = "Nome do projeto"
  type        = string
}

variable "environment" {
  description = "Ambiente de deploy"
  type        = string
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
}

variable "private_subnet_ids" {
  description = "IDs das subnets privadas para as instâncias"
  type        = list(string)
}

variable "security_group_id" {
  description = "ID do Security Group para as instâncias"
  type        = string
}

variable "target_group_arns" {
  description = "ARNs dos Target Groups do ALB"
  type        = list(string)
  default     = []
}

variable "asg_min_size" {
  description = "Número mínimo de instâncias no ASG"
  type        = number
  default     = 1
}

variable "asg_max_size" {
  description = "Número máximo de instâncias no ASG"
  type        = number
  default     = 3
}

variable "asg_desired_capacity" {
  description = "Número desejado de instâncias no ASG"
  type        = number
  default     = 1
}

variable "app_port" {
  description = "Porta da aplicação"
  type        = number
  default     = 8080
}

variable "log_level" {
  description = "Nível de log da aplicação"
  type        = string
  default     = "INFO"
}

variable "root_volume_size" {
  description = "Tamanho do volume raiz em GB"
  type        = number
  default     = 20
}

variable "enable_detailed_monitoring" {
  description = "Habilitar monitoramento detalhado do EC2"
  type        = bool
  default     = false
}

variable "cpu_scale_up_threshold" {
  description = "Percentual de CPU para escalar para cima"
  type        = number
  default     = 70
}

variable "cpu_scale_down_threshold" {
  description = "Percentual de CPU para escalar para baixo"
  type        = number
  default     = 30
}

variable "secrets_manager_secret_name" {
  description = "Nome do secret no AWS Secrets Manager (deixe vazio para não usar)"
  type        = string
  default     = ""
  sensitive   = true
}

variable "common_tags" {
  description = "Tags comuns aplicadas a todos os recursos"
  type        = map(string)
  default     = {}
}
