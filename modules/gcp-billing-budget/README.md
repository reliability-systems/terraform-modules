# gcp-billing-budget

Monthly budget with actual-spend and forecast alerts, scoped to a whole billing account or to specific projects.

> Budgets alert; they do not stop spending.

```hcl
module "budget" {
  source = "git::https://github.com/reliability-systems/terraform-modules.git//modules/gcp-billing-budget?ref=v0.1.0"

  billing_account = "012345-6789AB-CDEF01"
  display_name    = "billing-account-monthly"
  amount          = 50
  thresholds      = [0.25, 0.5, 0.75, 0.9, 1.0]
}
```

**Authenticating as a user (ADC)?** The Budget API needs a quota project. Pass a provider with
`billing_project = "<seed-project>"` and `user_project_override = true`.

| Input | Default | Notes |
|---|---|---|
| `billing_account` | required | `012345-6789AB-CDEF01` |
| `display_name` | required | |
| `amount` | required | Whole units |
| `currency_code` | `USD` | Must match the account |
| `project_numbers` | `[]` | Empty = whole account |
| `thresholds` | `[0.5, 0.9, 1.0]` | Actual spend |
| `forecast_thresholds` | `[1.0]` | Forecasted spend |
| `credit_types_treatment` | `EXCLUDE_ALL_CREDITS` | Gross usage; right for free trials |
| `notification_channels` | `[]` | Monitoring channel IDs |
| `disable_default_iam_recipients` | `false` | Billing admins get email by default |
