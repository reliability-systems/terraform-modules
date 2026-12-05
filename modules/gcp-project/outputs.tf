output "project_id" {
  description = "Project ID (with suffix if enabled)."
  value       = google_project.this.project_id
}

output "project_number" {
  description = "Project number."
  value       = google_project.this.number
}

output "labels" {
  description = "Effective labels."
  value       = google_project.this.labels
}

output "enabled_apis" {
  description = "APIs enabled by this module."
  value       = sort([for s in google_project_service.this : s.service])
}
