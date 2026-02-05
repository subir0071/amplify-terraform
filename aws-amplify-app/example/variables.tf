variable "amplify_app_name" {
  type    = string
  default = "example-admin-dashboard"
}

variable "github_repo" {
  type    = string
  default = "https://github.com/example-org/example-repo"
}

variable "github_token" {
  description = "GitHub personal access token (set via tfvars or TF_VAR_github_token). Do NOT commit this value."
  type        = string
  sensitive   = true
  default     = ""
}

variable "amplify_app_root" {
  type    = string
  default = "apps/admin-dashboard"
}

variable "node_version" {
  type    = string
  default = "20"
}

variable "branch_name" {
  type    = string
  default = "main"
}

variable "stage" {
  type    = string
  default = "PRODUCTION"
}

variable "env" {
  type    = string
  default = "prod"
}

variable "region" {
  type    = string
  default = "us-east-1"
}