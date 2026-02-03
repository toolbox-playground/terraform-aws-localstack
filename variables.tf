variable "project_name" {
  description = "Nome do projeto para tags e recursos"
  type        = string
  default     = "terraform-lab"
}

variable "region" {
  description = "Região AWS"
  type        = string
  default     = "sa-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Zonas de disponibilidade"
  type        = list(string)
  default     = ["sa-east-1a", "sa-east-1b"]
}

variable "db_instance_class" {
  description = "Classe da instância RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Armazenamento alocado para o RDS (GB)"
  type        = number
  default     = 20
}

variable "db_engine" {
  description = "Engine do banco de dados"
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "Versão do engine do banco"
  type        = string
  default     = "8.0"
}

variable "db_name" {
  description = "Nome do banco de dados"
  type        = string
  default     = "wordpressdb"
}

variable "db_username" {
  description = "Usuário do banco de dados"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Senha do banco de dados"
  type        = string
  default     = "LabPassword123!"
  sensitive   = true
}

variable "eks_cluster_version" {
  description = "Versão do Kubernetes para o EKS"
  type        = string
  default     = "1.28"
}

variable "eks_node_instance_type" {
  description = "Tipo de instância para os nodes do EKS"
  type        = string
  default     = "t3.medium"
}


