output "nginx_container_name" {
  description = "The name of the nginx container"
  value       = docker_container.nginx.name
}

output "postgres_container_name" {
  description = "The name of the postgres container"
  value       = docker_container.postgres.name
}

output "nginx_url" {
  description = "URL to reach nginx on host"
  value       = "http://localhost:${var.nginx_port}"
}

output "postgres_connection" {
  value = "postgresql://${var.db_user}:${var.db_password}@localhost:${var.postgres_port}/${var.db_name}"
}
