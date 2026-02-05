terraform {
  required_version = ">= 1.14.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "aws-amplify-app" {
  source = "../"

  amplify_app_name = var.amplify_app_name
  github_repo      = var.github_repo
  github_token     = var.github_token
  amplify_app_root = var.amplify_app_root
  node_version     = var.node_version
  branch_name      = var.branch_name
  stage            = var.stage
  env              = var.env
  region           = var.region
}