terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "grafana" {
  name = "grafana-binance:latest"
  build {
    context = "../grafana-iac"
  }
}

resource "docker_container" "grafana" {
  name  = "grafana"
  image = docker_image.grafana.image_id
  ports {
    internal = 3000
    external = 3000
  }
  volumes = [
    "${path.module}/../grafana-iac/provisioning:/etc/grafana/provisioning"
  ]
  env = [
    "GF_SECURITY_ADMIN_USER=admin",
    "GF_SECURITY_ADMIN_PASSWORD=admin"
  ]
}
