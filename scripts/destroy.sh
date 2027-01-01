#!/usr/bin/env bash
set -euo pipefail

echo "==> Destroying Terraform-managed AWS infrastructure..."
terraform destroy

echo "==> Cleanup complete."
