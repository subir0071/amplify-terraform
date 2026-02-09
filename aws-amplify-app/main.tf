terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region #"us-east-1"
}

resource "aws_amplify_app" "gf_amplify_app" {
  name       = var.amplify_app_name # "nx-angular-app-one"
  repository = var.github_repo # "https://github.com/YOUR_ORG/YOUR_REPO"

  oauth_token = var.github_token


  platform = "WEB"


  build_spec = templatefile("${path.module}/amplify.tftpl", {
    nx_app_name       = var.amplify_app_name,
    amplify_app_root  = var.amplify_app_root
    })
  environment_variables = {
    AMPLIFY_MONOREPO_APP_ROOT = var.amplify_app_root
    NX_DAEMON = "false"
    NODE_VERSION = var.node_version
    AMPLIFY_DIFF_DEPLOY = "false"
  }


enable_branch_auto_build = true
enable_branch_auto_deletion = true

  iam_service_role_arn = aws_iam_role.amplify_role.arn
}

resource "aws_amplify_branch" "branch_config" {
  app_id      = aws_amplify_app.gf_amplify_app.id
  branch_name = var.branch_name   #"master"

  framework = "Angular"
  stage     = var.stage 

  environment_variables = {
    AMPLIFY_MONOREPO_APP_ROOT = var.amplify_app_root #"apps/your-angular-app-name"
    NX_DAEMON    = "false"
    NODE_VERSION = var.node_version #"20"
    ENV          = var.env # "prod"
    AMPLIFY_DIFF_DEPLOY       = "true"
  }
}


resource "aws_iam_role" "amplify_role" {
  name = "amplify-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "amplify.amazonaws.com"
        }
      },
    ]
  })
  
}

resource "aws_iam_role_policy_attachment" "amplify_role_attachment" {
  role       = aws_iam_role.amplify_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmplifyBackendDeployFullAccess"
}