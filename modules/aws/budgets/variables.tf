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
variable "environment" {
  type = string
  description = "Environment"
  default = "prd"
}
