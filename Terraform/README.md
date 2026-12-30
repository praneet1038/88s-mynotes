# Terraform

This folder contains introductory Terraform notes and a small AWS configuration example.

## Learning materials

- [Terraform introduction](notes_intro.md) — benefits, initial setup, and the core workflow.
- [Terraform commands](notes_commands.md) — common CLI commands and notes on variables and configuration.

## Example configuration

- [terraform.tf](terraform.tf) declares the required Terraform and AWS provider versions.
- [main.tf](main.tf) configures AWS in `us-east-1`, looks up a recent Ubuntu 24.04 AMI, and defines a `t2.micro` EC2 instance.

Terraform loads all `.tf` files in the current directory together. Before running this example, install Terraform, configure AWS credentials, and confirm that you are working in the intended AWS account and region.

## Basic workflow

Run these commands from this folder:

```sh
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Review the plan before applying: creating AWS resources may incur charges. To remove resources managed by this configuration, run `terraform destroy` and review its plan before confirming.

Terraform state is stored locally in this example and is excluded from Git. Keep state files private; for shared or production use, configure an appropriate remote backend.