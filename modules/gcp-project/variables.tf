variable "name" {
  description = "Base project ID. A 4-hex suffix is appended when random_suffix = true (then max 25 chars)."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{4,28}[a-z0-9]$", var.name))
    error_message = "name must be 6-30 chars, start with a letter, and use lowercase letters, digits and hyphens."
  }
}

variable "display_name" {
  description = "Human-readable project name. Defaults to name."
  type        = string
  default     = null
}

variable "random_suffix" {
  description = "Append -xxxx so the globally unique project ID never collides."
  type        = bool
  default     = true
}

variable "folder_id" {
  description = "Folder to create the project in: folders/<id> or <id>. Projects directly under the org are not allowed."
  type        = string

  validation {
    condition     = can(regex("^(folders/)?[0-9]+$", var.folder_id))
    error_message = "folder_id must look like folders/123 or 123."
  }
}

variable "billing_account" {
  description = "Billing account ID to link, e.g. 012345-6789AB-CDEF01."
  type        = string

  validation {
    condition     = can(regex("^[A-F0-9]{6}-[A-F0-9]{6}-[A-F0-9]{6}$", var.billing_account))
    error_message = "billing_account must look like 012345-6789AB-CDEF01."
  }
}

variable "labels" {
  description = "Project labels. Must include environment, owner and cost-center. managed-by=terraform is added automatically."
  type        = map(string)

  validation {
    condition     = alltrue([for k in ["environment", "owner", "cost-center"] : contains(keys(var.labels), k)])
    error_message = "labels must include environment, owner and cost-center."
  }

  validation {
    condition = alltrue([
      for k, v in var.labels : can(regex("^[a-z][a-z0-9_-]{0,62}$", k)) && can(regex("^[a-z0-9_-]{0,63}$", v))
    ])
    error_message = "Label keys and values must be lowercase letters, digits, hyphens or underscores (max 63 chars)."
  }
}

variable "activate_apis" {
  description = "APIs to enable, in addition to the baseline (serviceusage, cloudresourcemanager, iam)."
  type        = list(string)
  default     = []
}

variable "deletion_policy" {
  description = "PREVENT blocks destroy. Switch to DELETE (and apply) before intentionally removing a project."
  type        = string
  default     = "PREVENT"

  validation {
    condition     = contains(["PREVENT", "ABANDON", "DELETE"], var.deletion_policy)
    error_message = "deletion_policy must be PREVENT, ABANDON or DELETE."
  }
}

variable "budget" {
  description = "Optional monthly budget scoped to this project. null = no budget."
  type = object({
    amount                 = number
    thresholds             = optional(list(number), [0.5, 0.9, 1.0])
    forecast_thresholds    = optional(list(number), [1.0])
    credit_types_treatment = optional(string, "EXCLUDE_ALL_CREDITS")
    notification_channels  = optional(list(string), [])
  })
  default = null
}
