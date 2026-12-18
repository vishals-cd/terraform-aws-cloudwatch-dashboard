#Module      : LABEL
#Description : Terraform label module variables.
variable "name" {
  type        = string
  default     = ""
  description = "Name  (e.g. `app` or `cluster`)."
}

variable "repository" {
  type        = string
  default     = "https://github.com/clouddrove/terraform-aws-s3"
  description = "Terraform current module repo"
}

variable "environment" {
  type        = string
  default     = ""
  description = "Environment (e.g. `prod`, `dev`, `staging`)."
}

variable "label_order" {
  type        = list(any)
  default     = []
  description = "Label order, e.g. `name`,`application`."
}

variable "managedby" {
  type        = string
  default     = "hello@clouddrove.com"
  description = "ManagedBy, eg 'CloudDrove'."
}

# Module      : CLOUDWATCH DASHBOARD
# Description : Terraform CloudWatch Dashboard module variables.
variable "enable" {
  type        = bool
  default     = true
  description = "Conditionally create CloudWatch Dashboard."
}

variable "dashboard_body" {
  type        = any
  default     = null
  description = "CloudWatch dashboard body as a JSON string or Terraform object."
}

variable "dashboard_name" {
  type        = string
  default     = null
  description = "Optional explicit CloudWatch dashboard name. Defaults to the generated label ID."
}

variable "region" {
  type        = string
  default     = null
  description = "Optional AWS Region for this dashboard. Defaults to the provider Region."
}

variable "dashboard_variables" {
  type        = any
  default     = null
  description = "Optional CloudWatch dashboard variables array. See AWS dashboard variable syntax."
}
