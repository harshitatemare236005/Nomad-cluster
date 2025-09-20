resource "docker_container" "nomad_server" {
  name  = "nomad-server"
  image = "hashicorp/nomad:1.6.4"
  networks_advanced {
    name = docker_network.nomad_network.name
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

  command = "agent -server -bootstrap-expect=1 -dev -client=0.0.0.0 -bind=0.0.0.0"
  restart = "unless-stopped"
}
