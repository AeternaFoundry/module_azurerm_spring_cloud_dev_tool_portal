variable "spring_cloud_dev_tool_portals" {
  description = <<EOT
Map of spring_cloud_dev_tool_portals, attributes below
Required:
    - name
    - spring_cloud_service_id
Optional:
    - application_accelerator_enabled
    - application_live_view_enabled
    - public_network_access_enabled
    - sso (block):
        - client_id (optional)
        - client_secret (optional)
        - metadata_url (optional)
        - scope (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                            = string
    spring_cloud_service_id         = string
    application_accelerator_enabled = optional(bool)
    application_live_view_enabled   = optional(bool)
    public_network_access_enabled   = optional(bool)
    sso = optional(object({
      client_id     = optional(string)
      client_secret = optional(string)
      metadata_url  = optional(string)
      scope         = optional(set(string))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dev_tool_portals : (
        contains(["default"], v.name)
      )
    ])
    error_message = "must be one of: \"default\""
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dev_tool_portals : (
        v.sso == null || (v.sso.client_id == null || (length(v.sso.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dev_tool_portals : (
        v.sso == null || (v.sso.client_secret == null || (length(v.sso.client_secret) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dev_tool_portals : (
        v.sso == null || (v.sso.metadata_url == null || (length(v.sso.metadata_url) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_dev_tool_portals : (
        v.sso == null || (v.sso.scope == null || (alltrue([for x in v.sso.scope : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

