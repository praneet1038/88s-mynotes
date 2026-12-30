`terraform fmt`
 automatically reformats all configuration files in the current directory according to HashiCorp's recommended style
 
`terraform init`
Initialization creates a file named .terraform.lock.hcl which specifies the exact provider versions used with your workspace, ensuring consistency between runs.

`terraform validate`
Validate if configuration is syntactically valid and internally consistent. Identifies errors in configuration.

terraform plan
![alt text](images/image-1.png)
terraform apply

![alt text](images/image.png)

terraform show - print workspace's entire state 
![alt text](images/image-2.png)

terraform state list

terraform destroy

Syntax of conditions in Terraform 

Syntax of variables in Terraform

order of priority for to read variables
1. command line
2. terraform.tfvars
3. env variable
4. default variables

