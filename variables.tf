variable "nginx_port" {
  description = "Host port for Nginx"
  type        = number
  default     = 8080
}

variable "postgres_port" {
  description = "Host port for PostgreSQL"
  type        = number
  default     = 5433
}

variable "db_user" {
  description = "Database username"
  type        = string
  default     = "cloud_user"
}

variable "db_password" {
  description = "Database password"
  type        = string
  default     = "cloud_pass"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "cloudforge"
}
