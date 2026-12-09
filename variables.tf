variable "billing_enrollment_account_scope_lookup" {
  description = <<EOT
Map of billing_enrollment_account_scope_lookup, attributes below
Required:
    - billing_account_name
    - enrollment_account_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    billing_account_name    = string
    enrollment_account_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.billing_enrollment_account_scope_lookup : (
        length(v.billing_account_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.billing_enrollment_account_scope_lookup : (
        length(v.enrollment_account_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

