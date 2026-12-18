provider "aws" {
  region = "ap-south-1"
}

module "cloudwatch_dashboard" {
  source      = "clouddrove/cloudwatch-dashboard/aws"
  name        = "lambda-dashboard"
  environment = "test"
  region      = "ap-south-1"

  dashboard_body = {
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          region = "ap-south-1"
          title  = "Lambda invocations"
          view   = "timeSeries"
          period = 300
          stat   = "Sum"
          metrics = [
            ["AWS/Lambda", "Invocations", "FunctionName", "orders-api"]
          ]
        }
      }
    ]
  }

  dashboard_variables = [
    {
      type       = "property"
      property   = "FunctionName"
      inputType  = "select"
      id         = "function_name"
      label      = "Lambda function"
      defaultValue = "orders-api"
      visible    = true
      values = [
        {
          label = "Orders API"
          value = "orders-api"
        },
        {
          label = "Payments API"
          value = "payments-api"
        }
      ]
    }
  ]
}
