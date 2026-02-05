output "app_name" {
  description = "The name of the Amplify app"
  value       = aws_amplify_app.gf_amplify_app.name
}

output "amplify_app_arn" {
  description = "The ARN of the Amplify app"
  value       = aws_amplify_app.gf_amplify_app.arn
}