# Nginx Container
resource "docker_container" "nginx" {
  image = "nginx:latest"
  name  = "nginx_server"

  ports {
    internal = 80
    external = var.nginx_port
  }

  restart = "unless-stopped"
}

# PostgreSQL Container
resource "docker_container" "postgres" {
  image = "postgres:13"
  name  = "postgres_db"

  env = [
    "POSTGRES_USER=${var.db_user}",
    "POSTGRES_PASSWORD=${var.db_password}",
    "POSTGRES_DB=${var.db_name}"
  ]

  ports {
    internal = 5432
    external = var.postgres_port
  }

  restart = "unless-stopped"
}
