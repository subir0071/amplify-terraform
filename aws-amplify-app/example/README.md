# Example: `as-amplify-app` module

This directory shows a minimal example of how to call the module as `as-amplify-app`.

## Quick start

1. cd into this folder:

   ```bash
   cd aws-amplify-app/example
   terraform init
   terraform plan
   # ensure TF_VAR_github_token or terraform.tfvars is set with a valid token
   terraform apply
   ```

2. Notes:
   - Provide a GitHub token with repo access via `terraform.tfvars` or environment variable `TF_VAR_github_token`.
   - Do not commit real tokens into source control.
   - Update `github_repo` and `amplify_app_root` to match your monorepo layout.

## Useful tips
- To avoid rebuilding for each environment, consider using runtime config in the Angular app (assets/config.json or window.__env).
- AWS credentials should be provided via environment variables or a shared credentials file.
