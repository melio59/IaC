
output "nginx_container_id" {
  description = "L'identifiant du conteneur nginx"
  value       = docker_container.nginx.id
}

output "client_container_ids" {
  description = "Les identifiants de tous les conteneurs clients"
  value       = docker_container.client[*].id
}

output "client_container_names" {
  description = "Les noms de tous les conteneurs clients"
  value       = docker_container.client[*].name
}

output "server_container_ids" {
  description = "Les identifiants de tous les conteneurs serveurs"
  value       = { for name, container in docker_container.server : name => container.id }
}

output "server_container_names" {
  description = "Les noms de tous les conteneurs serveurs"
  value       = { for name, container in docker_container.server : name => container.name }
}

# Exercice 7: Output pour afficher les machines configurées
output "machines_configuration" {
  description = "Configuration des machines virtuelles"
  value = {
    for machine in var.machines : machine.name => {
      vcpu      = machine.vcpu
      disk_size = "${machine.disk_size} Go"
      region    = machine.region
    }
  }
}