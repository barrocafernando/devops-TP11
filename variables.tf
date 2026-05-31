# ============================================
# variables.tf — Declaracion de variables
# ============================================

variable "environment" {
  description = "Entorno de deployment (dev, staging, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "El entorno debe ser dev, staging o prod."
  }
}

variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "devops-portfolio"
}

variable "postgres_image" {
  description = "Imagen de Postgres"
  type        = string
  default     = "postgres:16-alpine"
}

variable "postgres_password" {
  description = "Password de Postgres"
  type        = string
  sensitive   = true
  default     = "devops123"
}

variable "postgres_db" {
  description = "Nombre de la base de datos"
  type        = string
  default     = "notesdb"
}

variable "backend_image" {
  description = "Imagen del backend Flask"
  type        = string
  default     = "python:3.12-slim"
}

variable "backend_port" {
  description = "Puerto del backend"
  type        = number
  default     = 5000
}

variable "backend_replicas" {
  description = "Numero de contenedores del backend"
  type        = number
  default     = 1

  validation {
    condition     = var.backend_replicas >= 1 && var.backend_replicas <= 5
    error_message = "Las replicas deben estar entre 1 y 5."
  }
}

variable "frontend_image" {
  description = "Imagen del frontend Nginx"
  type        = string
  default     = "nginx:alpine"
}

variable "frontend_port" {
  description = "Puerto expuesto del frontend"
  type        = number
  default     = 8080
}

variable "network_subnet" {
  description = "Subnet de la red principal"
  type        = string
  default     = "172.20.0.0/16"
}

variable "monitoring_subnet" {
  description = "Subnet de la red de monitoreo"
  type        = string
  default     = "172.21.0.0/16"
}
