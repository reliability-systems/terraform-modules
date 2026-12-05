mock_provider "google" {}

variables {
  display_name = "nonprod"
  parent       = "organizations/123456789012"
}

run "creates_folder_under_parent" {
  command = plan

  assert {
    condition     = google_folder.this.parent == "organizations/123456789012"
    error_message = "Folder parent must come from var.parent."
  }

  assert {
    condition     = google_folder.this.deletion_protection == true
    error_message = "Deletion protection must default to true."
  }
}

run "rejects_bare_numeric_parent" {
  command = plan

  variables {
    parent = "123456789012"
  }

  expect_failures = [var.parent]
}
