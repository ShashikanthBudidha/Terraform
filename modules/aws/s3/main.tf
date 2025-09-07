provider "aws" {
  region                   = "ap-south-1"
  shared_credentials_files = ["~/.aws/credentials"]
  profile                  = "tuto"
}

locals {
  region       = "ap-south-1"
  organization = "sloopstash"
}

# --- S3 Buckets ---

resource "aws_s3_bucket" "crm_s3_app_stt_bkt" {
  bucket        = "${var.prefix}-crm-s3-app-stt-bkt"
  force_destroy = false

  tags = {
    Name         = "${var.prefix}-crm-s3-app-stt-bkt"
    Description  = "S3 bucket for CRM application static files"
    Environment  = var.environment
    Organization = local.organization
  }
}

resource "aws_s3_bucket" "crm_s3_app_log_bkt" {
  bucket        = "${var.prefix}-crm-s3-app-log-bkt"
  force_destroy = false

  tags = {
    Name         = "${var.prefix}-crm-s3-app-log-bkt"
    Description  = "S3 bucket for CRM application logs"
    Environment  = var.environment
    Organization = local.organization
  }
}

resource "aws_s3_bucket" "crm_s3_app_repl_bkt" {
  bucket        = "${var.prefix}-crm-s3-app-repl-bkt"
  force_destroy = false

  tags = {
    Name         = "${var.prefix}-crm-s3-app-repl-bkt"
    Description  = "S3 bucket for CRM application replication"
    Environment  = var.environment
    Organization = local.organization
  }
}

# --- Ownership Controls ---

resource "aws_s3_bucket_ownership_controls" "crm_s3_app_stt_bkt_ownership_controls" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id

  rule {
    object_ownership = "ObjectWriter"  # consider "BucketOwnerEnforced" for easier management
  }
}

resource "aws_s3_bucket_ownership_controls" "crm_s3_app_log_bkt_ownership_controls" {
  bucket = aws_s3_bucket.crm_s3_app_log_bkt.id

  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_ownership_controls" "crm_s3_app_repl_bkt_ownership_controls" {
  bucket = aws_s3_bucket.crm_s3_app_repl_bkt.id

  rule {
    object_ownership = "ObjectWriter"
  }
}

# --- Versioning ---

resource "aws_s3_bucket_versioning" "crm_s3_app_stt_bkt_versioning" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_versioning" "crm_s3_app_log_bkt_versioning" {
  bucket = aws_s3_bucket.crm_s3_app_log_bkt.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_versioning" "crm_s3_app_repl_bkt_versioning" {
  bucket = aws_s3_bucket.crm_s3_app_repl_bkt.id

  versioning_configuration {
    status = "Enabled"
  }
}

# --- Server-Side Encryption ---

resource "aws_s3_bucket_server_side_encryption_configuration" "crm_s3_app_stt_bkt_encryption" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "crm_s3_app_log_bkt_encryption" {
  bucket = aws_s3_bucket.crm_s3_app_log_bkt.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "crm_s3_app_repl_bkt_encryption" {
  bucket = aws_s3_bucket.crm_s3_app_repl_bkt.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# --- CORS Configuration ---

resource "aws_s3_bucket_cors_configuration" "crm_s3_app_stt_bkt_cors" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id

  cors_rule {
    allowed_origins = ["*"]
    allowed_headers = ["*"]
    allowed_methods = ["GET", "HEAD"]
    expose_headers  = []
    max_age_seconds = 86400
  }
}

# --- Lifecycle Rules ---

resource "aws_s3_bucket_lifecycle_configuration" "crm_s3_log_bkt_lifecycle" {
  bucket = aws_s3_bucket.crm_s3_app_log_bkt.id

  rule {
    id     = "log-bkt-rule"
    status = "Enabled"

    filter {
      prefix = "nginx"
    }

    expiration {
      days = 30
    }
  }
}

# --- IAM Policy for CRM App S3 Access ---

resource "aws_iam_policy" "crm_iam_s3_plcy" {
  name        = "crm-iam-s3-plcy"
  description = "IAM policy for CRM app to access specific S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "001"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ]
        Resource = [
          "arn:aws:s3:::${var.prefix}-crm-s3-app-stt-bkt",
          "arn:aws:s3:::${var.prefix}-crm-s3-app-stt-bkt/*",
          "arn:aws:s3:::${var.prefix}-crm-s3-app-log-bkt",
          "arn:aws:s3:::${var.prefix}-crm-s3-app-log-bkt/*"
        ]
      }
    ]
  })

  tags = {
    Name         = "${var.prefix}-crm-iam-s3-policy"
    Description  = "IAM policy for CRM S3 buckets"
    Environment  = var.environment
    Organization = local.organization
  }
}

# --- S3 Access Points ---

resource "aws_s3_access_point" "crm_s3_app_stt_vpc_ap" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id
  name   = "${var.prefix}-crm-s3-app-stt-vpc-ap"

  vpc_configuration {
    vpc_id = var.crm_pvc_net_id
  }
}

resource "aws_s3_access_point" "crm_s3_app_stt_internet_ap" {
  bucket = aws_s3_bucket.crm_s3_app_stt_bkt.id
  name   = "${var.prefix}-crm-s3-app-stt-internet-ap"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "001"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::202533536232:user/tuto"
        }
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          "arn:aws:s3:ap-south-1:367757173503:accesspoint/${var.prefix}-crm-s3-app-stt-internet-ap",
          "arn:aws:s3:ap-south-1:367757173503:accesspoint/${var.prefix}-crm-s3-app-stt-internet-ap/object/*"
        ]
      }
    ]
  })
}

