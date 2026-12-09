variable "advisor_suppressions" {
  description = <<EOT
Map of advisor_suppressions, attributes below
Required:
    - name
    - recommendation_id
    - resource_id
Optional:
    - ttl
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name              = string
    recommendation_id = string
    resource_id       = string
    ttl               = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.advisor_suppressions : (
        v.ttl == null || (can(regex("^(?:[0-9]{1,2}:)?[0-9]{2}:[0-9]{2}:[0-9]{2}$", v.ttl)))
      )
    ])
    error_message = "[from validate.Duration: must match ^(?:[0-9]{1,2}:)?[0-9]{2}:[0-9]{2}:[0-9]{2}$]"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

