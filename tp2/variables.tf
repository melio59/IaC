variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t2.micro"
}

variable "bucket_name" {
  description = "Nom du bucket S3"
  type        = string
  default     = "my-terraform-bucket-tp2"
}

variable "instance_name" {
  description = "Nom de l'instance EC2"
  type        = string
  default     = "nginx-server"
}

variable "http_port" {
  description = "Port HTTP pour le groupe de sécurité"
  type        = number
  default     = 80
}

variable "ssh_port" {
  description = "Port SSH pour le groupe de sécurité"
  type        = number
  default     = 22
}

# Variables pour l'instance base de données
variable "db_instance_type" {
  description = "Type d'instance EC2 pour la base de données"
  type        = string
  default     = "t2.micro"
}

variable "db_instance_name" {
  description = "Nom de l'instance EC2 base de données"
  type        = string
  default     = "database-server"
}
