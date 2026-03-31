provider "aws" {
  region = "us-east-1"
}

module "webserver_cluster" {
  source = "../../../modules/webserver-cluster"

  vpc_cidr           = var.vpc_cidr
  vpc_name           = var.vpc_name
  public_subnets     = var.public_subnets
  min_size           = var.min_size
  max_size           = var.max_size
  desired_capacity   = var.desired_capacity
  server_port        = var.server_port
  enable_autoscaling = var.enable_autoscaling
  environment        = var.environment
}

output "alb_url" {
  value = module.webserver_cluster.alb_dns_name
}

output "asg_name" {
  value = module.webserver_cluster.asg_name
}
