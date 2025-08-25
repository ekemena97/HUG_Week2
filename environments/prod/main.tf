terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "networking" {
  source               = "../../modules/networking"
  name                 = var.name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  tags                 = var.tags
}

module "compute" {
  source             = "../../modules/compute"
  name               = var.name
  tags               = var.tags
  vpc_id             = module.networking.vpc_id
  public_subnet_ids  = module.networking.public_subnet_ids
  private_subnet_ids = module.networking.private_subnet_ids
  sg_alb_id          = module.networking.sg_alb_id
  sg_app_id          = module.networking.sg_app_id

  asg_min                = var.asg_min
  asg_max                = var.asg_max
  asg_desired            = var.asg_desired
  instance_type          = var.instance_type
  target_cpu_utilization = var.target_cpu_utilization
}

module "database" {
  source             = "../../modules/database"
  name               = var.name
  tags               = var.tags
  private_subnet_ids = module.networking.private_subnet_ids
  sg_db_id           = module.networking.sg_db_id

  username     = var.db_username
  password     = var.db_password
  db_name      = var.db_name
  multi_az     = var.db_multi_az
}

module "monitoring" {
  source     = "../../modules/monitoring"
  name       = var.name
  tags       = var.tags
  asg_name   = module.compute.asg_name
  alert_email = var.alert_email
}

output "alb_dns_nameee" {
  value = module.compute.alb_dns_name
}
