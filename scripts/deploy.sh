#!/usr/bin/env bash
set -euo pipefail

if [ ! -f "terraform.tfvars" ]; then
  echo "Error: terraform.tfvars not found. Copy terraform.tfvars.example and update your values first."
  exit 1
fi

echo "==> Formatting Terraform files..."
terraform fmt -recursive

echo "==> Initializing Terraform..."
terraform init

echo "==> Validating configuration..."
terraform validate

echo "==> Generating execution plan..."
terraform plan -out=tfplan

echo "==> Applying execution plan..."
terraform apply tfplan
rm -f tfplan

echo "==> Deployment complete!"
terraform output
