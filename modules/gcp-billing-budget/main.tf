# Budgets ALERT, they do not cap spend.
resource "google_billing_budget" "this" {
  billing_account = var.billing_account
  display_name    = var.display_name

  budget_filter {
    projects               = length(var.project_numbers) > 0 ? [for n in var.project_numbers : "projects/${n}"] : null
    credit_types_treatment = var.credit_types_treatment
    calendar_period        = "MONTH"
  }

  amount {
    specified_amount {
      currency_code = var.currency_code
      units         = tostring(var.amount)
    }
  }

  dynamic "threshold_rules" {
    for_each = toset(var.thresholds)
    content {
      threshold_percent = threshold_rules.value
      spend_basis       = "CURRENT_SPEND"
    }
  }

  dynamic "threshold_rules" {
    for_each = toset(var.forecast_thresholds)
    content {
      threshold_percent = threshold_rules.value
      spend_basis       = "FORECASTED_SPEND"
    }
  }

  # Only send this block when it differs from the API defaults: the Budget API omits a
  # default-only all_updates_rule on read, which otherwise causes a diff on every plan.
  dynamic "all_updates_rule" {
    for_each = length(var.notification_channels) > 0 || var.disable_default_iam_recipients ? [1] : []
    content {
      monitoring_notification_channels = var.notification_channels
      disable_default_iam_recipients   = var.disable_default_iam_recipients
    }
  }

  lifecycle {
    precondition {
      condition     = !var.disable_default_iam_recipients || length(var.notification_channels) > 0
      error_message = "With default recipients disabled you must set notification_channels, or nobody is alerted."
    }
  }
}
