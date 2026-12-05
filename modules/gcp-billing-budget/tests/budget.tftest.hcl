mock_provider "google" {}

variables {
  billing_account = "012345-6789AB-CDEF01"
  display_name    = "test-budget"
  amount          = 50
}

run "account_wide_by_default" {
  command = plan

  assert {
    condition     = google_billing_budget.this.budget_filter[0].projects == null
    error_message = "No project_numbers must mean a billing-account-wide budget."
  }

  assert {
    condition     = google_billing_budget.this.budget_filter[0].credit_types_treatment == "EXCLUDE_ALL_CREDITS"
    error_message = "Default must track gross spend so alerts fire on a free trial."
  }
}

run "rejects_lowercase_billing_account" {
  command = plan

  variables {
    billing_account = "012345-6789ab-cdef01"
  }

  expect_failures = [var.billing_account]
}

run "rejects_silent_budget" {
  command = plan

  variables {
    disable_default_iam_recipients = true
  }

  expect_failures = [google_billing_budget.this]
}
