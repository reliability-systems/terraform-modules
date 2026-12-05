output "id" {
  description = "Budget resource ID."
  value       = google_billing_budget.this.id
}

output "name" {
  description = "Budget resource name (billingAccounts/<id>/budgets/<id>)."
  value       = google_billing_budget.this.name
}
