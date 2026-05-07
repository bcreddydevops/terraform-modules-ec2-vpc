module "vpc_sg" {
  source = "./modules/vpc_sg"

  project     = var.project
  environment = var.environment
}

module "ec2" {
  source = "./modules/ec2"

  project           = var.project
  environment       = var.environment
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.vpc_sg.subnet_id
  security_group_id = module.vpc_sg.security_group_id
}