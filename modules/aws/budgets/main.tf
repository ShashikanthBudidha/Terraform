provider "aws" {
  region                  = "ap-south-1"
  shared_credentials_files = ["~/.aws/credentials"]
  profile                 = "tuto"
}

resource "aws_budgets_budget" "sloopstash_budget" {
  name         = var.budget_name
  budget_type  = "COST"
  time_unit    = "MONTHLY"

  limit_amount = var.limit_amount
  limit_unit   = "USD"

  notification {
    comparison_operator       = "GREATER_THAN"
    threshold                 = 80
    threshold_type            = "PERCENTAGE"
    notification_type         = "FORECASTED"
    subscriber_email_addresses = var.subscriber_email_addresses
  }
}

