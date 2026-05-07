# Terraform Modules Demo

This project demonstrates Terraform custom modules with:

- VPC Module
- Security Group Module
- EC2 Module
- DEV and PROD environments
- NGINX installation
- Custom HTML page

## Folder Structure

```text
terraform-modules-demo/
├── provider.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── dev.tfvars
├── prod.tfvars
└── modules/
    ├── vpc_sg/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── ec2/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf


Root Module
   |
   |-- calls vpc_sg module
   |       |
   |       |-- creates VPC
   |       |-- creates Subnet
   |       |-- creates Security Group
   |
   |-- calls ec2 module
           |
           |-- uses subnet_id from vpc_sg module
           |-- uses security_group_id from vpc_sg module
           |-- creates EC2
           |-- installs NGINX
```

## DEV Commands

```bash
terraform init
terraform validate
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars -auto-approve
```

## PROD Commands

```bash
terraform plan -var-file=prod.tfvars
terraform apply -var-file=prod.tfvars -auto-approve
```

## Destroy

```bash
terraform destroy -var-file=dev.tfvars -auto-approve
terraform destroy -var-file=prod.tfvars -auto-approve
```

## Author

BCReddy DevOps
https://github.com/bcreddydevops
