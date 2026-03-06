variable "docker_image_name" {
  description = "Nom de l'image Docker à utiliser"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Nom du conteneur Docker"
  type        = string
  default     = "nginx-terraform"
}

variable "external_port" {
  description = "Port externe exposé"
  type        = number
  default     = 8082
}

variable "internal_port" {
  description = "Port interne du conteneur"
  type        = number
  default     = 80
}

variable "client_count" {
  description = "Nombre de conteneurs clients à déployer"
  type        = number
  default     = 3
}

variable "server_names" {
  description = "Liste des noms de serveurs à déployer"
  type        = set(string)
  default     = ["web", "api", "database"]
}


variable "machines" {
  description = "Liste des machines virtuelles à déployer"
  type = list(object({
    name      = string
    vcpu      = number
    disk_size = number
    region    = string
  }))
  
  default = [
    {
      name      = "vm-web"
      vcpu      = 4
      disk_size = 50
      region    = "eu-west-1"
    },
    {
      name      = "vm-database"
      vcpu      = 8
      disk_size = 100
      region    = "us-east-1"
    },
    {
      name      = "vm-api"
      vcpu      = 2
      disk_size = 30
      region    = "ap-southeast-1"
    }
  ]
  
  
  validation {
    condition = alltrue([
      for machine in var.machines : machine.vcpu >= 2 && machine.vcpu <= 64
    ])
    error_message = "Le nombre de vCPU doit être entre 2 et 64."
  }
  
  
  validation {
    condition = alltrue([
      for machine in var.machines : machine.disk_size >= 20
    ])
    error_message = "La taille du disque doit être au minimum 20 Go."
  }
  
  
  validation {
    condition = alltrue([
      for machine in var.machines : contains(["eu-west-1", "us-east-1", "ap-southeast-1"], machine.region)
    ])
    error_message = "La région doit être l'une des suivantes : eu-west-1, us-east-1, ap-southeast-1."
  }
}
