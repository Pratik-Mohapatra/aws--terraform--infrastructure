# AWS Cloud Infrastructure Provisioning using Terraform

Modular Infrastructure as Code (IaC) project that provisions a multi-tier AWS network topology and compute environment using Terraform.

## Architecture Overview
- **Custom VPC (`10.0.0.0/16`)**: Isolated virtual network with DNS support and hostnames enabled.
- **Public Subnet (`10.0.1.0/24`)**: Attached to an Internet Gateway via a public route table; hosts an Nginx web/bastion EC2 instance.
- **Private Subnet (`10.0.2.0/24`)**: Isolated subnet with a dedicated private route table; hosts an internal EC2 instance accessible only from the public security group.
- **Security Groups**: Least-privilege ingress rules separating public web/SSH traffic from internal private-tier access.
- **GitHub Actions CI**: Automated `terraform fmt` and `terraform validate` checks on every push and pull request.
- **Helper Scripts**: Bash scripts in `scripts/` for repeatable `deploy` and `destroy` workflows.

## Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.5.0
- [AWS CLI](https://aws.amazon.com/cli/) configured (`aws configure`)
- An existing AWS EC2 Key Pair in your target region

## Usage

1. **Clone the repository**
   ```bash
   git clone https://github.com/Pratik-Mohapatra/aws-terraform-infra.git
   cd aws-terraform-infra
   ```

2. **Create your variables file**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
   Update `key_name` and `allowed_ssh_cidr` inside `terraform.tfvars`.

3. **Deploy using Terraform or the helper script**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
   Or via Bash:
   ```bash
   chmod +x scripts/deploy.sh scripts/destroy.sh
   ./scripts/deploy.sh
   ```

4. **Tear down resources (avoid AWS charges)**
   ```bash
   terraform destroy
   # or ./scripts/destroy.sh
   ```
