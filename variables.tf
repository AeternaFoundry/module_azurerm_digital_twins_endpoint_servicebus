variable "digital_twins_endpoint_servicebus" {
  description = <<EOT
Map of digital_twins_endpoint_servicebus, attributes below
Required:
    - digital_twins_id
    - name
    - servicebus_primary_connection_string (or both of the two fields below)
    - servicebus_primary_connection_string_key_vault_id (with servicebus_primary_connection_string_key_vault_secret_name, reads servicebus_primary_connection_string from Key Vault instead)
    - servicebus_primary_connection_string_key_vault_secret_name (with servicebus_primary_connection_string_key_vault_id, reads servicebus_primary_connection_string from Key Vault instead)
    - servicebus_secondary_connection_string (or both of the two fields below)
    - servicebus_secondary_connection_string_key_vault_id (with servicebus_secondary_connection_string_key_vault_secret_name, reads servicebus_secondary_connection_string from Key Vault instead)
    - servicebus_secondary_connection_string_key_vault_secret_name (with servicebus_secondary_connection_string_key_vault_id, reads servicebus_secondary_connection_string from Key Vault instead)
Optional:
    - dead_letter_storage_secret
    - dead_letter_storage_secret_key_vault_id (with dead_letter_storage_secret_key_vault_secret_name, reads dead_letter_storage_secret from Key Vault instead)
    - dead_letter_storage_secret_key_vault_secret_name (with dead_letter_storage_secret_key_vault_id, reads dead_letter_storage_secret from Key Vault instead)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    digital_twins_id                                             = string
    name                                                         = string
    servicebus_primary_connection_string                         = optional(string)
    servicebus_primary_connection_string_key_vault_id            = optional(string)
    servicebus_primary_connection_string_key_vault_secret_name   = optional(string)
    servicebus_secondary_connection_string                       = optional(string)
    servicebus_secondary_connection_string_key_vault_id          = optional(string)
    servicebus_secondary_connection_string_key_vault_secret_name = optional(string)
    dead_letter_storage_secret                                   = optional(string)
    dead_letter_storage_secret_key_vault_id                      = optional(string)
    dead_letter_storage_secret_key_vault_secret_name             = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        v.servicebus_primary_connection_string != null || (v.servicebus_primary_connection_string_key_vault_id != null && v.servicebus_primary_connection_string_key_vault_secret_name != null)
      )
    ])
    error_message = "must set servicebus_primary_connection_string, or both servicebus_primary_connection_string_key_vault_id and servicebus_primary_connection_string_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        v.servicebus_secondary_connection_string != null || (v.servicebus_secondary_connection_string_key_vault_id != null && v.servicebus_secondary_connection_string_key_vault_secret_name != null)
      )
    ])
    error_message = "must set servicebus_secondary_connection_string, or both servicebus_secondary_connection_string_key_vault_id and servicebus_secondary_connection_string_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        (v.servicebus_primary_connection_string_key_vault_id == null) == (v.servicebus_primary_connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both servicebus_primary_connection_string_key_vault_id and servicebus_primary_connection_string_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        (v.servicebus_secondary_connection_string_key_vault_id == null) == (v.servicebus_secondary_connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both servicebus_secondary_connection_string_key_vault_id and servicebus_secondary_connection_string_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        (v.dead_letter_storage_secret_key_vault_id == null) == (v.dead_letter_storage_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both dead_letter_storage_secret_key_vault_id and dead_letter_storage_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        (length(v.name) >= 3 && length(v.name) <= 63) && (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.name)))
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; must begin with a letter or number, end with a letter or number and contain only letters, numbers, and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        can(regex("^(/[^/]+/[^/]+)+$", v.digital_twins_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        v.servicebus_primary_connection_string == null || (length(v.servicebus_primary_connection_string) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        v.servicebus_secondary_connection_string == null || (length(v.servicebus_secondary_connection_string) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.digital_twins_endpoint_servicebus : (
        v.dead_letter_storage_secret == null || (length(v.dead_letter_storage_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

