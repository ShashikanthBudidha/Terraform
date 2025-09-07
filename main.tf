terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.30.0"
    }
  }
  backend "local" {}
  required_version = "1.0.1"
}

module "budgets" {
  source = "./modules/aws/budgets"
  environment = var.environment
  budget_name = var.budget_name
  limit_amount = var.limit_amount 
  subscriber_email_addresses = var.subscriber_email_addresses
}

module "aws_iam" {
  source = "./modules/aws/IAM"
  environment = var.environment

}

module "aws_vpc" {
  source = "./modules/aws/VPC"
  cidr_block = var.cidr_block
  aws_vpc_name = var.aws_vpc_name
  environment = var.environment
  crm_vpc_nat_sn_1            = var.crm_vpc_nat_sn_1
  crm_vpc_nat_sn_2            = var.crm_vpc_nat_sn_2
  crm_vpc_nginx_sn_1          = var.crm_vpc_nginx_sn_1
  crm_vpc_nginx_sn_2          = var.crm_vpc_nginx_sn_2
  crm_vpc_redis_sn_1          = var.crm_vpc_redis_sn_1
  crm_vpc_redis_sn_2          = var.crm_vpc_redis_sn_2
  crm_vpc_loadbalancer_sn_1   = var.crm_vpc_loadbalancer_sn_1
  crm_vpc_loadbalancer_sn_2   = var.crm_vpc_loadbalancer_sn_2
  crm_vpc_bastion_sn_1        = var.crm_vpc_bastion_sn_1
  crm_vpc_bastion_sn_2        = var.crm_vpc_bastion_sn_2
  crm_vpc_app_sn_1            = var.crm_vpc_app_sn_1
  crm_vpc_app_sn_2            = var.crm_vpc_app_sn_2
}

module "aws_s3_buckets" {
  source = "./modules/aws/S3"
  environment = var.environment
  prefix = var.prefix
  crm_pvc_net_id = module.aws_vpc.crm_pvc_net_id
}

