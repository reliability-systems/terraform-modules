variable "billing_account" {
  description = "Billing account ID, e.g. 012345-6789AB-CDEF01."
  type        = string

  validation {
    condition     = can(regex("^[A-F0-9]{6}-[A-F0-9]{6}-[A-F0-9]{6}$", var.billing_account))
    error_message = "billing_account must look like 012345-6789AB-CDEF01."
  }
}

variable "display_name" {
  description = "Budget name shown in the Billing console."
  type        = string
}

variable "amount" {
  description = "Monthly budget amount in whole currency units."
  type        = number

  validation {
    condition     = var.amount >= 1 && floor(var.amount) == var.amount
    error_message = "amount must be a whole number >= 1."
  }
}

variable "currency_code" {
  description = "Must match the billing account currency."
  type        = string
  default     = "USD"
}

variable "project_numbers" {
  description = "Project NUMBERS to scope the budget to. Empty = whole billing account."
  type        = list(string)
  default     = []
}

variable "thresholds" {
  description = "Alert at these fractions of the budget, based on actual spend."
  type        = list(number)
  default     = [0.5, 0.9, 1.0]
}

variable "forecast_thresholds" {
  description = "Alert when FORECASTED month-end spend crosses these fractions."
  type        = list(number)
  default     = [1.0]
}

variable "credit_types_treatment" {
  description = <<-EOT
    EXCLUDE_ALL_CREDITS tracks gross usage. Use this on a free trial: with credits included,
    net spend stays at $0 and the alerts never fire.
  EOT
  type        = string
  default     = "EXCLUDE_ALL_CREDITS"

  validation {
    condition     = contains(["INCLUDE_ALL_CREDITS", "EXCLUDE_ALL_CREDITS"], var.credit_types_treatment)
    error_message = "credit_types_treatment must be INCLUDE_ALL_CREDITS or EXCLUDE_ALL_CREDITS."
  }
}

variable "notification_channels" {
  description = "Cloud Monitoring notification channel IDs (projects/<p>/notificationChannels/<id>)."
  type        = list(string)
  default     = []
}

variable "disable_default_iam_recipients" {
  description = "If false, billing admins and users get email alerts automatically."
  type        = bool
  default     = false
}
