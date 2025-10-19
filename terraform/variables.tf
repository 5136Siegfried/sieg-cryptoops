variable "project_name" {
  description = "Nom du projet"
  type        = string
  default     = "crypto-ops"
}

variable "environment" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "region" {
  description = "Région du provider"
  type        = string
  default     = "eu-west-1"
}

variable "grafana_admin_user" {
  description = "Utilisateur admin Grafana"
  type        = string
  sensitive   = true
}

variable "grafana_admin_password" {
  description = "Mot de passe admin Grafana"
  type        = string
  sensitive   = true
}

variable "binance_api_key" {
  description = "Clé API Binance"
  type        = string
  sensitive   = true
}

variable "binance_api_secret" {
  description = "Secret API Binance"
  type        = string
  sensitive   = true
}

variable "instance_type" {
  description = "Type de VM (si cloud)"
  type        = string
  default     = "t3.small"
}

variable "enable_alerting" {
  description = "Active ou non la stack d'alerting"
  type        = bool
  default     = true
}
