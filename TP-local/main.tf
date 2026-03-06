terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.5.0"
    }
  }
}

provider "docker" {
  host = "tcp://localhost:2375"
}


resource "docker_network" "app_network" {
  name = "app-network"
}

resource "docker_image" "nginx" {
  name         = var.docker_image_name
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id
  
  
  networks_advanced {
    name    = docker_network.app_network.name
    aliases = ["nginx"]
  }
  
  ports {
    internal = var.internal_port
    external = var.external_port
  }

  provisioner "local-exec" {
    command = "powershell -Command \"Start-Sleep -Seconds 3; $response = Invoke-WebRequest -Uri http://127.0.0.1:${var.external_port} -UseBasicParsing; if ($response.Content -match 'Welcome') { Write-Host '✓ Test PASSED: Welcome message found in Nginx response' -ForegroundColor Green } else { Write-Error 'Test FAILED: Welcome message not found'; exit 1 }\""
  }
}


resource "docker_image" "curl" {
  name         = "appropriate/curl:latest"
  keep_locally = true
}



resource "docker_container" "client" {
  count = var.client_count
  
  name  = "client-${count.index}"
  image = docker_image.curl.image_id
  
  
  networks_advanced {
    name = docker_network.app_network.name
  }
  
  
  command = [
    "sh",
    "-c",
    "while true; do echo 'Client ${count.index} - Testing nginx...'; curl -s http://nginx:80 && echo 'Success!' || echo 'Failed!'; sleep 30; done"
  ]
  
  # Garder le conteneur en vie
  must_run = true
  
  depends_on = [docker_container.nginx]
}


resource "docker_container" "server" {
  for_each = var.server_names
  
  name  = "server-${each.key}"
  image = docker_image.curl.image_id
  
  
  networks_advanced {
    name = docker_network.app_network.name
  }
  
  # sleep de 30 secondes
  command = [
    "sh",
    "-c",
    "while true; do echo 'Server ${each.key} - Testing nginx...'; curl -s http://nginx:80 && echo 'Success!' || echo 'Failed!'; sleep 30; done"
  ]
  
  
  must_run = true
  
  depends_on = [docker_container.nginx]
}