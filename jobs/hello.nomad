job "hello" {
  datacenters = ["dc1"]
  type        = "service"

  group "example" {
    count = 1

    task "web" {
      driver = "raw_exec"

      config {
        image = "hashicorp/http-echo"
        args  = ["-text=Hello Nomad!"]
        port_map {
          http = 5678
        }
      }

      resources {
        cpu    = 500
        memory = 256
        network {
          mbits = 10
          port "http" {}
        }
      }
    }
  }
}
