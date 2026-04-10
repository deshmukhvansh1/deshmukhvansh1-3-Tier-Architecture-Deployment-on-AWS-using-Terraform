module "vpc" {
  source = "./modules/vpc"
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

module "web" {
  source         = "./modules/ec2"
  name   = "web-server"
  subnet_id      = module.vpc.public_subnet_id   
  is_public      = true
  sg_id          = module.security.web_sg
  instance_type  = var.instance_type
}

module "app" {
  source         = "./modules/ec2"
  name   = "app-server"
  subnet_id      = module.vpc.private_subnet_ids[0]   
  is_public      = false
  sg_id          = module.security.app_sg
  instance_type  = var.instance_type
}

module "db" {
  source       = "./modules/rds"
  db_username  = var.db_username
  db_password  = var.db_password
  subnet_ids   = module.vpc.private_subnet_ids   
  sg_id        = module.security.db_sg
}