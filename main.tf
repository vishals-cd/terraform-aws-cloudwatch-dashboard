#Module      : CLOUDWATCH DASHBOARD MODULE
#Description : Terraform module creates Cloudwatch Dashboard on AWS for monitoriing AWS services.

##-----------------------------------------------------------------------------
## Labels module callled that will be used for naming and tags.
##-----------------------------------------------------------------------------
module "labels" {
  source      = "clouddrove/labels/aws"
  version     = "1.3.1"
  name        = var.name
  repository  = var.repository
  environment = var.environment
  managedby   = var.managedby
  label_order = var.label_order
}

locals {
  dashboard_body = var.dashboard_body == null ? null : (
    can(jsondecode(var.dashboard_body)) ? jsondecode(var.dashboard_body) : var.dashboard_body
  )
  effective_dashboard_body = var.dashboard_variables == null ? local.dashboard_body : merge(
    local.dashboard_body == null ? {} : local.dashboard_body,
    { variables = var.dashboard_variables }
  )
}

resource "aws_cloudwatch_dashboard" "default" {
  count          = var.enable ? 1 : 0
  dashboard_name = coalesce(var.dashboard_name, module.labels.id)
  dashboard_body = local.effective_dashboard_body == null ? null : jsonencode(local.effective_dashboard_body)
  region         = var.region
}
