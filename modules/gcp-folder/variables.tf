variable "display_name" {
  description = "Folder display name. 3-30 characters: letters, digits, spaces, hyphens and underscores."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9][A-Za-z0-9 _-]{1,28}[A-Za-z0-9]$", var.display_name))
    error_message = "display_name must be 3-30 characters of letters, digits, spaces, hyphens or underscores."
  }
}

variable "parent" {
  description = "Parent of the folder: organizations/<id> or folders/<id>."
  type        = string

  validation {
    condition     = can(regex("^(organizations|folders)/[0-9]+$", var.parent))
    error_message = "parent must look like organizations/123 or folders/123."
  }
}

variable "deletion_protection" {
  description = "Block terraform destroy of the folder."
  type        = bool
  default     = true
}

variable "iam_bindings" {
  description = "role => members. Authoritative per role: for each listed role, members not in the list are removed. Roles not listed are untouched."
  type        = map(list(string))
  default     = {}
}
