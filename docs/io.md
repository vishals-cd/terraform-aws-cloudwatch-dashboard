## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| dashboard\_body | CloudWatch dashboard body as a JSON string or Terraform object. | `any` | `null` | no |
| dashboard\_name | Optional explicit CloudWatch dashboard name. Defaults to the generated label ID. | `string` | `null` | no |
| dashboard\_variables | Optional CloudWatch dashboard variables array. | `any` | `null` | no |
| enable | Conditionally create CloudWatch Dashboard. | `bool` | `true` | no |
| environment | Environment (e.g. `prod`, `dev`, `staging`). | `string` | `""` | no |
| label\_order | Label order, e.g. `name`,`application`. | `list(any)` | `[]` | no |
| managedby | ManagedBy, eg 'CloudDrove'. | `string` | `"hello@clouddrove.com"` | no |
| name | Name  (e.g. `app` or `cluster`). | `string` | `""` | no |
| repository | Terraform current module repo | `string` | `"https://github.com/clouddrove/terraform-aws-s3"` | no |
| region | Optional AWS Region for this dashboard. Defaults to the provider Region. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| dashboard\_arn | The Amazon Resource Name (ARN) of the dashboard |

