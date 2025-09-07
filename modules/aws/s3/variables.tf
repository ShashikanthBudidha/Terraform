variable "environment" {
  type = string
  description = "Environment"
}

variable "prefix" {
  description = "Prefix for resources."
  type        = string
}

variable "crm_pvc_net_id" {
  type = string
}
