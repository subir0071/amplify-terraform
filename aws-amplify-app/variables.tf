variable "amplify_app_name" {
  description = "Name of the Amplify app"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository URL"
  type        = string
}

variable "github_token" {
  description = "GitHub personal access token"
  type        = string
}

variable "amplify_app_root" {
  description = "Root directory of the Amplify app within the monorepo"
  type        = string
}

variable "node_version" {
  description = "Node.js version to use"
  type        = string
}

variable "branch_name" {
  description = "Branch name for the Amplify branch"
  type        = string
}

variable "stage" {
  description = "Stage for the Amplify branch (e.g., PRODUCTION, STAGING)"
  type        = string
}

variable "env" {
  description = "Environment for the Amplify branch (e.g., prod, staging)"
  type        = string
}
variable "region" {
  description = "AWS region to deploy the Amplify app"
  type        = string
}

variable "github_app_installation_token" {
  description = "GitHub App installation token (optional). If set it will be used instead of github_token."
  type        = string
  sensitive   = true
  default     = ""
}