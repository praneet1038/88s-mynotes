### Terraform advantages
1. connects to any platform, cloud (aws, azure, gcp etc)
2. Version control of infrastructure as it can remember the state and history of the infrastructure
3. Consistent infra on D,U,P
4. CRUD - inventory management
5. Cost optimization by destroying or shutdown dev/test infra in off-peak hours and recreating when required
6. Dependency management - dependent resources, assets can also be managed from Terraform like security groups. This is automated in Terraform
7. Reusable infra - code/T.modules can be reused 
8. Saves time & avoid human errors
9. state of infra is stored in terraform.tfstate file for resource lifecycle management

### Terraform sandbox to experiment
[Terraform sandbox](https://developer.hashicorp.com/terraform/sandbox)


### Initial setup

1. download Terraform and copy to C:\Softwares
2. Edit and add C:\Softwares path to system environment variables
3. Open Gitbash and terraform version to confirm installation
4. Install AWS cli
5. configure AWS account

#### Core Terraform workflow
1. Write
2. Execution Plan
3. Apply
4. Destroy (if required)

