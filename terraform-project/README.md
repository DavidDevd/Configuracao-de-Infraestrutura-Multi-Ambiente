<div align="center">

# 🏗️ Terraform AWS — Infraestrutura Multi-Ambiente

[![Terraform](https://img.shields.io/badge/Terraform-≥1.5.0-7B42BC?logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![AWS](https://img.shields.io/badge/AWS-Provider_~5.0-FF9900?logo=amazonaws&logoColor=white)](https://registry.terraform.io/providers/hashicorp/aws/latest)
[![IaC](https://img.shields.io/badge/IaC-Infrastructure_as_Code-0D9488)](.)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](.)

Infraestrutura como Código para provisionar uma aplicação web distribuída em **três ambientes isolados** (dev, staging e prod) na AWS, com módulos reutilizáveis, segurança aplicada por padrão e Auto Scaling.

</div>

---

## 📐 Arquitetura

```
                          ┌──────────┐
                          │ Internet │
                          └────┬─────┘
                               │
                    ┌──────────▼──────────┐
                    │  Application Load   │
                    │  Balancer  (ALB)    │
                    │  Subnets Públicas   │
                    └──────────┬──────────┘
                               │  (apenas tráfego do ALB)
                    ┌──────────▼──────────┐
                    │   Auto Scaling      │
                    │   Group  (EC2)      │
                    │   Subnets Privadas  │
                    └──────────┬──────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
    ┌─────────▼──────┐ ┌───────▼──────┐ ┌──────▼────────┐
    │ AWS Secrets    │ │ AWS SSM      │ │ CloudWatch     │
    │ Manager        │ │ Session Mgr  │ │ Alarms + Logs  │
    └────────────────┘ └──────────────┘ └───────────────┘
```

### Diferenças por ambiente

| Recurso              | `dev`           | `staging`      | `prod`                |
|----------------------|-----------------|----------------|-----------------------|
| Instância EC2        | `t3.micro`      | `t3.small`     | `t3.medium`           |
| ASG min / max        | 1 / 2           | 1 / 3          | 2 / 10                |
| AZs                  | 2               | 2              | **3**                 |
| NAT Gateway          | ❌ (sem custo)  | ✅             | ✅                    |
| Acesso SSH           | ✅ (restrito)   | ❌ via SSM     | ❌ via SSM            |
| HTTPS / ACM          | Opcional        | Recomendado    | **Obrigatório**       |
| Deletion Protection  | ❌              | ❌             | ✅                    |
| Monitoramento EC2    | Básico          | Detalhado      | Detalhado             |
| Log Level            | `DEBUG`         | `INFO`         | `WARN`                |
| Volume raiz (EBS)    | 20 GB           | 30 GB          | 50 GB                 |

---

## 📁 Estrutura do Projeto

```
terraform-project/
│
├── modules/                    # Módulos reutilizáveis
│   ├── vpc/                    # VPC, subnets, IGW, NAT, route tables
│   ├── security_groups/        # Security Groups do ALB e das EC2
│   ├── alb/                    # Load Balancer, Target Group, Listeners
│   └── ec2/                    # Launch Template, ASG, IAM Role, CloudWatch
│
├── environments/
│   ├── dev/                    # t3.micro · 1–2 instâncias · SSH ativo
│   ├── staging/                # t3.small · 1–3 instâncias · SSM
│   └── prod/                   # t3.medium · 2–10 instâncias · 3 AZs
│
├── .gitignore                  # Exclui *.tfstate, .terraform/, segredos
└── README.md
```

---

## 🔐 Decisões Técnicas

### Por que módulos separados?

Cada módulo (`vpc`, `security_groups`, `alb`, `ec2`) tem responsabilidade única e é chamado pelos três ambientes. Isso garante que uma mudança na lógica de rede seja aplicada consistentemente em dev, staging e prod — sem duplicação de código.

### Por que pastas separadas por ambiente?

Comparado a *workspaces*, pastas separadas oferecem **state files totalmente isolados**, histórico de mudanças independente por ambiente e menor risco de um `apply` acidental em prod ao trabalhar em dev.

### Segredos fora do código

Credenciais nunca aparecem em `.tf` ou `.tfvars`. O fluxo é:
1. **Tempo de deploy**: variáveis sensíveis via `export TF_VAR_*`
2. **Tempo de execução**: aplicação busca segredos direto no **AWS Secrets Manager** via IAM Role com escopo mínimo (`meu-projeto/<ambiente>/*`)

### Segurança aplicada por padrão

- **IMDSv2 obrigatório** → previne SSRF via metadados da instância
- **EBS criptografado** → dados em repouso protegidos em todos os ambientes
- **EC2 em subnet privada** → instâncias nunca expostas diretamente à Internet
- **SSM Session Manager** → acesso a instâncias sem abrir porta 22
- **State remoto com lock** → S3 criptografado + DynamoDB evita conflitos de estado

---

## 🚀 Como Usar

### Pré-requisitos

- Terraform ≥ 1.5.0
- AWS CLI configurado (`aws configure`)
- Backend S3 + DynamoDB criados (ver abaixo)

### 1. Criar o backend remoto (uma vez)

```bash
# Bucket para o estado
aws s3api create-bucket --bucket meu-projeto-terraform-state --region us-east-1
aws s3api put-bucket-versioning \
  --bucket meu-projeto-terraform-state \
  --versioning-configuration Status=Enabled

# Tabela para lock
aws dynamodb create-table \
  --table-name terraform-state-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST
```

### 2. Deploy por ambiente

```bash
cd environments/dev          # ou staging / prod

terraform init               # inicializa providers e backend
terraform plan               # visualiza o que será criado
terraform apply              # aplica a infraestrutura
```

### 3. Deploy de produção (com aprovação explícita)

```bash
cd environments/prod

# Exportar variáveis sensíveis
export TF_VAR_certificate_arn="arn:aws:acm:us-east-1:123456789:certificate/..."
export TF_VAR_secrets_manager_secret_name="meu-projeto/prod/app"

# Gerar e revisar o plano
terraform plan -out=prod.tfplan
terraform show prod.tfplan

# Aplicar somente após revisão
terraform apply prod.tfplan
```

### 4. Destruir (apenas dev/staging)

```bash
cd environments/dev
terraform destroy
```

> ⚠️ Prod tem `enable_deletion_protection = true` no ALB. Remova a proteção antes de destruir.

---

## 🛠️ Comandos Úteis

```bash
terraform fmt -recursive     # formata todos os arquivos .tf
terraform validate           # valida a sintaxe
terraform output             # exibe os outputs do ambiente
terraform state list         # lista recursos gerenciados

# Acessar instância sem SSH (SSM)
aws ssm start-session --target <instance-id>
```

---

## 🔗 Dependências entre Recursos

```
VPC
 ├── Subnets públicas  → Internet Gateway → Route Table pública
 └── Subnets privadas  → NAT Gateway      → Route Table privada

Security Groups (depende da VPC)
 ├── ALB SG    → permite HTTP/HTTPS da Internet
 └── EC2 SG    → permite tráfego apenas do ALB SG

ALB (depende: Subnets públicas + ALB SG)
 └── Target Group → Listener HTTP → redireciona para HTTPS
                  → Listener HTTPS → forward para Target Group

EC2 / ASG (depende: Subnets privadas + EC2 SG + Target Group ARN)
 └── Launch Template → IAM Role → Instance Profile
                     → EBS criptografado
                     → IMDSv2 obrigatório
```

---

<div align="center">
  <sub>Projeto desenvolvido como desafio de IaC com Terraform · AWS · Multi-ambiente</sub>
</div>
![alt text](image-1.png)