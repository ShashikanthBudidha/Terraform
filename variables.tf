variable "environment" {
  type = string
  description = "Environment"
  default = "prd"
}
variable "budget_name" {
  description = "Name of budget."
  type        = string
  default     = "sloopstash_budget"
}
variable "limit_amount" {
  description = "The amount of cost to limit the budget to."
  type        = number
  default     = 1000
}
variable "subscriber_email_addresses" {
  description = "List of email addresses to notify when the budget threshold is reached."
  type        = list(string)
  default     = ["shashi111675@gmail.com"]
}
variable "cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.0.0/16"
}

variable "aws_vpc_name" {
  description = "Name of the VPC."
  type        = string
  default     = "crm_pvc_net"
}

variable "crm_vpc_redis_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.1.0/24"
}
variable "crm_vpc_redis_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.2.0/24"
}

variable "crm_vpc_app_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.3.0/24"
}

variable "crm_vpc_app_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.4.0/24"
}
variable "crm_vpc_nginx_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.5.0/24"
}
variable "crm_vpc_nginx_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.6.0/24"
}
variable "crm_vpc_bastion_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.7.0/24"
}
variable "crm_vpc_bastion_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.8.0/24"
}
variable "crm_vpc_nat_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.9.0/24"
}
variable "crm_vpc_nat_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.10.0/24"
}
variable "crm_vpc_loadbalancer_sn_1" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.11.0/24"
}
variable "crm_vpc_loadbalancer_sn_2" {
  description = "CIDR block for the VPC."
  type        = string
  default = "12.1.12.0/24"
}

variable "prefix" {
  description = "Prefix for resources."
  type        = string
}

variable "crm_pvc_net_id" {
  type = string
}
