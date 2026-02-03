# Lab Terraform + AWS - WordPress de Alta Disponibilidade no EKS

Este lab foi criado para ensinar conceitos fundamentais de Terraform e AWS através da construção de uma infraestrutura completa para hospedar um WordPress em Kubernetes (EKS).

## 📋 Visão Geral

Este projeto implementa uma arquitetura completa na AWS usando **LocalStack** para simular os serviços AWS localmente. A infraestrutura é projetada para rodar o WordPress em containers:

- **EKS (Elastic Kubernetes Service)**: Cluster Kubernetes gerenciado para orquestração de containers do WordPress
- **CloudFront**: CDN (Content Delivery Network) para distribuição global de conteúdo
- **RDS**: Banco de dados MySQL gerenciado para armazenar dados do WordPress
- **VPC**: Rede isolada com subnets públicas e privadas
- **Application Load Balancer**: Balanceador de carga para distribuir tráfego para os nodes do EKS

## 🏗️ Arquitetura da Infraestrutura

```
                    ┌─────────────────┐
                    │   CloudFront    │
                    │   (CDN Global)  │
                    └────────┬────────┘
                             │
                    ┌────────▼────────┐
                    │   ALB (80/443)  │
                    │ Load Balancer   │
                    └────────┬────────┘
                             │
                             ▼
        ┌─────────────────────────────────────────┐
        │              EKS Cluster                │
        │                                         │
        │   ┌─────────────┐     ┌─────────────┐   │
        │   │ Node AZ-1   │     │ Node AZ-2   │   │
        │   │  [WP Pod]   │     │  [WP Pod]   │   │
        │   └──────┬──────┘     └──────┬──────┘   │
        └──────────┼───────────────────┼──────────┘
                   │                   │
                   └─────────┬─────────┘
                             │
                    ┌────────▼────────┐
                    │   RDS MySQL     │
                    │  (Multi-AZ)     │
                    │  Private Subnet │
                    └─────────────────┘
```

### Componentes Principais

1. **VPC (Virtual Private Cloud)**
   - CIDR: `10.0.0.0/16`
   - 2 Subnets Públicas (10.0.1.0/24, 10.0.2.0/24)
   - 2 Subnets Privadas (10.0.3.0/24, 10.0.4.0/24)
   - Internet Gateway e NAT Gateway

2. **EKS Cluster**
   - Cluster Kubernetes gerenciado
   - Node Group com instâncias t3.medium
   - Configurado para alta disponibilidade em múltiplas AZs

3. **Application Load Balancer (ALB)**
   - Ponto de entrada do tráfego HTTP/HTTPS
   - Encaminha requisições para os nós do EKS (Target Group)

4. **CloudFront Distribution**
   - CDN na frente do ALB
   - Cache otimizado para assets estáticos
   - HTTPS forçado

5. **RDS MySQL**
   - Banco de dados gerenciado
   - Isolado em subnets privadas para segurança

## 🚀 Pré-requisitos

Certifique-se de ter instalado:
- **Terraform** e **tflocal** (plugin para LocalStack)
- **awslocal** (CLI)
- **kubectl** (para interagir com o cluster EKS)

## 📁 Estrutura do Projeto

```
terraform/
├── .gitignore              # Ignored files
├── provider.tf             # AWS Provider (LocalStack)
├── variables.tf            # Variables
├── vpc.tf                  # Networking (VPC, Subnets)
├── security.tf             # Security Groups
├── eks.tf                  # EKS Cluster & Node Groups
├── alb.tf                  # Load Balancer & Target Group
├── rds.tf                  # Database
├── cloudfront.tf           # CDN Distribution
├── outputs.tf              # Outputs (Endpoints, IDs)
└── README.md               # Documentation
```

## 🛠️ Como Usar

### 1. Iniciar o LocalStack
```bash
localstack start
```

### 2. Inicializar e Aplicar Terraform
```bash
tflocal init
tflocal plan
tflocal apply
```

### 3. Destruir
```bash
tflocal destroy
```

## 📚 Conceitos Abordados
- **Infrastructure as Code**: Todo o ambiente definido em código.
- **Microservices-ready**: Base preparada para deploy de containers.
- **Security**: Segmentação de rede e grupos de segurança.
- **Scalability**: Uso de EKS e Load Balancers para escalar horizontalmente.

---
**Bom aprendizado! 🚀**
