
module "network" {
  source = "../../modules/network"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  vpc_cidr = "10.20.0.0/16"

  availability_zones = [
    "us-east-1a",
    "us-east-1b"
  ]

  public_subnet_cidrs = [
    "10.20.1.0/24",
    "10.20.2.0/24"
  ]

  app_subnet_cidrs = [
    "10.20.11.0/24",
    "10.20.12.0/24"
  ]

  db_subnet_cidrs = [
    "10.20.21.0/24",
    "10.20.22.0/24"
  ]

  tags = {
    Owner = "student"
  }
}

module "security" {
  source = "../../modules/security"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  vpc_id = module.network.vpc_id

  tags = {
    Owner = "student"
  }
}

module "load_balancer" {
  source = "../../modules/load-balancer"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id

  target_port       = 80
  health_check_path = "/"

  tags = {
    Owner = "student"
  }
}

module "compute" {
  source = "../../modules/compute"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  ami_id                = var.app_ami_id
  instance_type         = "t3.micro"
  app_subnet_ids        = module.network.app_subnet_ids
  app_security_group_id = module.security.app_security_group_id
  target_group_arn      = module.load_balancer.target_group_arn

  min_size         = 2
  desired_capacity = 2
  max_size         = 4

  tags = {
    Owner = "student"
  }
}

module "database" {
  source = "../../modules/database"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  db_subnet_ids              = module.network.db_subnet_ids
  database_security_group_id = module.security.database_security_group_id

  db_name        = "appdb"
  db_username    = "dbadmin"
  instance_class = "db.t3.micro"

  allocated_storage = 20

  tags = {
    Owner = "student"
  }
  db_password = var.db_password
}

module "storage" {
  source = "../../modules/storage"

  project_name = "terraform-cloud-project"
  environment  = "dev"

  tags = {
    Owner = "student"
  }
}
