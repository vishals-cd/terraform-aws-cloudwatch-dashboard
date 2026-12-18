output "dashboard_arn" {
  description = "The ARN of the CloudWatch dashboard."
  value       = module.cloudwatch_dashboard.dashboard_arn
}
