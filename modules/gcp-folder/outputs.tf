output "id" {
  description = "Folder resource name, folders/<id>. Use this as parent/folder_id elsewhere."
  value       = google_folder.this.name
}

output "folder_id" {
  description = "Numeric folder ID."
  value       = google_folder.this.folder_id
}

output "display_name" {
  description = "Folder display name."
  value       = google_folder.this.display_name
}
