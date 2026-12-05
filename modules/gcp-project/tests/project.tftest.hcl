mock_provider "google" {}
mock_provider "random" {}

variables {
  name            = "rs-nonprod-platform"
  folder_id       = "folders/123456789012"
  billing_account = "012345-6789AB-CDEF01"
  labels = {
    environment = "nonprod"
    owner       = "dinesh"
    cost-center = "platform"
  }
}

run "secure_defaults" {
  command = plan

  assert {
    condition     = google_project.this.auto_create_network == false
    error_message = "Default network must not be created."
  }

  assert {
    condition     = google_project.this.deletion_policy == "PREVENT"
    error_message = "Projects must be protected from deletion by default."
  }

  assert {
    condition     = google_project.this.labels["managed-by"] == "terraform"
    error_message = "managed-by label must be added."
  }

  assert {
    condition     = google_project.this.folder_id == "123456789012"
    error_message = "folders/ prefix must be stripped."
  }

  assert {
    condition     = length(module.budget) == 0
    error_message = "No budget unless one is requested."
  }
}

run "budget_created_when_requested" {
  command = plan

  variables {
    budget = { amount = 25 }
  }

  assert {
    condition     = length(module.budget) == 1
    error_message = "Budget must be created when var.budget is set."
  }
}

run "requires_mandatory_labels" {
  command = plan

  variables {
    labels = { environment = "nonprod" }
  }

  expect_failures = [var.labels]
}

run "rejects_name_too_long_for_suffix" {
  command = plan

  variables {
    name = "rs-this-name-is-way-too-long"
  }

  expect_failures = [google_project.this]
}
