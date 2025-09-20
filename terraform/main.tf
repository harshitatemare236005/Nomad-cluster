terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 2.16"
    }
  }
}

provider "docker" {}

# Docker network for Nomad cluster
resource "docker_network" "nomad_net" {
  name = "nomad-network"
}

# Nomad Server
resource "docker_container" "nomad_server" {
  name  = "nomad-server"
  image = "hashicorp/nomad:1.6.4"
  networks_advanced {
    name = docker_network.nomad_net.name
  }
  ports {
    internal = 4646
    external = 4646
  }
  ports {
    internal = 4647
    external = 4647
  }
  ports {
    internal = 4648
    external = 4648
  }
  command = ["agent", "-server", "-bootstrap-expect=1", "-ui", "-dev"]
}

# Nomad Clients (scalable)
resource "docker_container" "nomad_client" {
  count = var.client_count
  name  = "nomad-client-${count.index}"
  image = "hashicorp/nomad:1.6.4"
  depends_on = [docker_container.nomad_server]

  networks_advanced {
    name = docker_network.nomad_net.name
  }

  command = ["agent", "-client", "-server=nomad-server:4647", "-dev"]
}
