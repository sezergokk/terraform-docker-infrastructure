# terraform-docker-infrastructure

Terraform project to provision a local Docker-based infrastructure with Nginx and PostgreSQL containers.

## What it does
- Creates an Nginx container exposed on host (default `http://localhost:8080`)
- Creates a PostgreSQL 13 container with configurable credentials and port

## Files
- `provider.tf`  - provider config
- `main.tf`      - container resources
- `variables.tf` - variables with defaults
- `outputs.tf`   - useful outputs
- `terraform.tfvars` - local overrides (KEEP OUT OF GIT)
- `.gitignore`   - recommended ignores

## Prerequisites
- Docker running locally
- Terraform installed
- (optional) psql client to test DB connection locally

## Quickstart
```bash
git clone <repo-url>
cd terraform-docker
terraform init
terraform apply
# visit http://localhost:8080

Cleanup
terraform destroy

Notes

Do NOT commit terraform.tfstate or any *.tfvars containing secrets.

For production, use a remote backend (S3 + DynamoDB lock) and proper persistent volumes for DB.