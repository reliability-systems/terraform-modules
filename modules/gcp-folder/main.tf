resource "google_folder" "this" {
  display_name        = var.display_name
  parent              = var.parent
  deletion_protection = var.deletion_protection
}

resource "google_folder_iam_binding" "this" {
  for_each = var.iam_bindings

  folder  = google_folder.this.name
  role    = each.key
  members = each.value
}
