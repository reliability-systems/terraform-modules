locals {
  baseline_apis = [
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
  ]

  project_id    = var.random_suffix ? "${var.name}-${random_id.suffix[0].hex}" : var.name
  labels        = merge(var.labels, { "managed-by" = "terraform" })
  activate_apis = toset(distinct(concat(local.baseline_apis, var.activate_apis)))
}

resource "random_id" "suffix" {
  count       = var.random_suffix ? 1 : 0
  byte_length = 2
}

resource "google_project" "this" {
  name                = coalesce(var.display_name, var.name)
  project_id          = local.project_id
  folder_id           = trimprefix(var.folder_id, "folders/")
  billing_account     = var.billing_account
  auto_create_network = false
  deletion_policy     = var.deletion_policy
  labels              = local.labels

  lifecycle {
    precondition {
      condition     = !var.random_suffix || length(var.name) <= 25
      error_message = "With random_suffix = true, name must be 25 chars or fewer (project IDs max out at 30)."
    }
  }
}

resource "google_project_service" "this" {
  for_each = local.activate_apis

  project                    = google_project.this.project_id
  service                    = each.value
  disable_on_destroy         = false
  disable_dependent_services = false
}

module "budget" {
  source = "../gcp-billing-budget"
  count  = var.budget == null ? 0 : 1

  billing_account        = var.billing_account
  display_name           = "${local.project_id}-monthly"
  amount                 = var.budget.amount
  project_numbers        = [google_project.this.number]
  thresholds             = var.budget.thresholds
  forecast_thresholds    = var.budget.forecast_thresholds
  credit_types_treatment = var.budget.credit_types_treatment
  notification_channels  = var.budget.notification_channels
}
