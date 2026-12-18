# terraform-aws-cloudwatch-dashboard basic example

This example creates a CloudWatch dashboard with a Lambda function selector. The selector switches the `FunctionName` dimension between the configured Lambda functions.

## Usage

```hcl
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
          region  = "ap-south-1"
          title   = "Lambda invocations"
          view    = "timeSeries"
          period  = 300
          stat    = "Sum"
          metrics = [["AWS/Lambda", "Invocations", "FunctionName", "orders-api"]]
        }
      }
    ]
  }

  dashboard_variables = [
    {
      type         = "property"
      property     = "FunctionName"
      inputType    = "select"
      id           = "function_name"
      label        = "Lambda function"
      defaultValue = "orders-api"
      visible      = true
      values = [
        { label = "Orders API",   value = "orders-api" },
        { label = "Payments API", value = "payments-api" }
      ]
    }
  ]
}
```

Create the Lambda functions named `orders-api` and `payments-api` in `ap-south-1` for the graphs to show metric data.
