# Terraform Project — Infrastructure as Code

## Overview
This project deploys core cloud infrastructure on AWS using Terraform.

## Resources Created
- VPC with public and private subnets
- Internet Gateway and Route Tables
- EC2 Instance (t3.micro)
- S3 Bucket with versioning
- Remote state stored in S3

## Project Structure
terraform-project/
├── main.tf              # Root module
├── variables.tf         # Input variables
├── outputs.tf           # Output values
├── backend.tf           # Remote state config
├── compute.tf           # EC2 resources
├── storage.tf           # S3 resources
├── policies/            # OPA policies
│   └── terraform_policy.rego
└── modules/
    ├── vpc/             # VPC module
    └── compute/         # Compute module

## How to Deploy
1. Install Terraform and AWS CLI
2. Run `aws configure` with your credentials
3. Run `terraform init`
4. Run `terraform plan`
5. Run `terraform apply`

## Policy Checks
Run OPA policy checks before deploying:
```bash
terraform show -json | opa eval -i - -d policies/terraform_policy.rego "data.terraform.policies.deny"
```

## Cleanup
To destroy all resources:
```bash
terraform destroy
```