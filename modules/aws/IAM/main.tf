provider "aws" {
  region                   = "ap-south-1"
  shared_credentials_files = ["~/.aws/credentials"]
  profile                  = "tuto"
}

# Create IAM User
resource "aws_iam_user" "tuto_user" {
  name = "tuto-user"

  tags = {
    Name         = "tuto-user"
    Environment  = var.environment
    Organization = "sloopstash"
    Region       = "ap-south-1"
  }
}

# Create IAM Access Key for the user
resource "aws_iam_access_key" "tuto_user_key" {
  user = aws_iam_user.tuto_user.name
}

# Admin Policy Document (Allow everything)
data "aws_iam_policy_document" "tuto_user_policy_admin" {
  statement {
    effect    = "Allow"
    actions   = ["*"]
    resources = ["*"]
  }
}

# Attach inline policy to the user
resource "aws_iam_user_policy" "admin_policy" {
  name   = "admin-policy"
  user   = aws_iam_user.tuto_user.name
  policy = data.aws_iam_policy_document.tuto_user_policy_admin.json
}



resource "aws_iam_role" "ec2_role" {
  name = "crm-iam-ec2-rl"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        },
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name         = "crm-iam-ec2-rl"
    Environment  = "stg"
    Stack        = "crm"
    Organization = "sloopstash"
  }
}

resource "aws_iam_role_policy_attachment" "attach_s3" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

resource "aws_iam_role_policy_attachment" "attach_ecr" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
}

resource "aws_iam_role_policy_attachment" "attach_eks_cni" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
}

resource "aws_iam_role_policy_attachment" "attach_eks_worker" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
}


resource "aws_iam_role" "crm_iam_s3_role" {
  name = "crm-iam-s3-rl"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "s3.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name         = "crm-iam-s3-rl"
    Environment  = "stg"
    Stack        = "crm"
    Organization = "sloopstash"
  }
}

resource "aws_iam_role_policy_attachment" "crm_s3_full_access" {
  role       = aws_iam_role.crm_iam_s3_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

