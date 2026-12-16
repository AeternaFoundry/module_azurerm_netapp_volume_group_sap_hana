variable "netapp_volume_group_sap_hanas" {
  description = <<EOT
Map of netapp_volume_group_sap_hanas, attributes below
Required:
    - account_name
    - application_identifier
    - group_description
    - location
    - name
    - resource_group_name
    - volume (block):
        - capacity_pool_id (required)
        - data_protection_replication (optional, block):
            - endpoint_type (optional)
            - remote_volume_location (required)
            - remote_volume_resource_id (required)
            - replication_frequency (required)
        - data_protection_snapshot_policy (optional, block):
            - snapshot_policy_id (required)
        - encryption_key_source (optional)
        - export_policy_rule (required, block):
            - allowed_clients (required)
            - nfsv3_enabled (required)
            - nfsv41_enabled (required)
            - root_access_enabled (optional)
            - rule_index (required)
            - unix_read_only (optional)
            - unix_read_write (optional)
        - key_vault_private_endpoint_id (optional)
        - name (required)
        - network_features (optional)
        - protocols (required)
        - proximity_placement_group_id (optional)
        - security_style (required)
        - service_level (required)
        - snapshot_directory_visible (required)
        - storage_quota_in_gb (required)
        - subnet_id (required)
        - tags (optional)
        - throughput_in_mibps (required)
        - volume_path (required)
        - volume_spec_name (required)
        - zone (optional)
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    account_name           = string
    application_identifier = string
    group_description      = string
    location               = string
    name                   = string
    resource_group_name    = string
    volume = list(object({
      capacity_pool_id = string
      data_protection_replication = optional(object({
        endpoint_type             = optional(string)
        remote_volume_location    = string
        remote_volume_resource_id = string
        replication_frequency     = string
      }))
      data_protection_snapshot_policy = optional(object({
        snapshot_policy_id = string
      }))
      encryption_key_source = optional(string)
      export_policy_rule = list(object({
        allowed_clients     = string
        nfsv3_enabled       = bool
        nfsv41_enabled      = bool
        root_access_enabled = optional(bool)
        rule_index          = number
        unix_read_only      = optional(bool)
        unix_read_write     = optional(bool)
      }))
      key_vault_private_endpoint_id = optional(string)
      name                          = string
      network_features              = optional(string)
      protocols                     = list(string)
      proximity_placement_group_id  = optional(string)
      security_style                = string
      service_level                 = string
      snapshot_directory_visible    = bool
      storage_quota_in_gb           = number
      subnet_id                     = string
      tags                          = optional(map(string))
      throughput_in_mibps           = number
      volume_path                   = string
      volume_spec_name              = string
      zone                          = optional(string)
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
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(v.volume) >= 2 && length(v.volume) <= 5
      )
    ])
    error_message = "Each volume list must contain between 2 and 5 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (length(item.export_policy_rule) >= 1 && length(item.export_policy_rule) <= 5)])
      )
    ])
    error_message = "Each export_policy_rule list must contain between 1 and 5 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        can(regex("^[a-zA-Z][-_\\da-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        can(regex("^[-_\\da-zA-Z]{3,64}$", v.account_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(v.group_description) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        length(v.application_identifier) >= 1 && length(v.application_identifier) <= 3
      )
    ])
    error_message = "must be between 1 and 3 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (can(regex("^[a-zA-Z][-_\\da-zA-Z]{0,63}$", item.name)))])
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (can(regex("^(/[^/]+/[^/]+)+$", item.capacity_pool_id)))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.proximity_placement_group_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.proximity_placement_group_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.zone == null || (length(item.zone) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (contains(["data", "log", "shared", "data-backup", "log-backup"], item.volume_spec_name))])
      )
    ])
    error_message = "must be one of: \"data\", \"log\", \"shared\", \"data-backup\", \"log-backup\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (can(regex("^[a-zA-Z][-\\da-zA-Z]{0,79}$", item.volume_path)))])
      )
    ])
    error_message = "must be between 1 and 80 characters in length and start with letters and contains only letters, numbers or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (contains(["Premium", "Standard", "Ultra", "Flexible"], item.service_level))])
      )
    ])
    error_message = "must be one of: \"Premium\", \"Standard\", \"Ultra\", \"Flexible\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (can(regex("^(/[^/]+/[^/]+)+$", item.subnet_id)))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (alltrue([for x in item.protocols : contains(["NFSv4.1", "NFSv3"], x)]))])
      )
    ])
    error_message = "must be one of: \"NFSv4.1\", \"NFSv3\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (contains(["ntfs", "unix"], item.security_style))])
      )
    ])
    error_message = "must be one of: \"ntfs\", \"unix\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.storage_quota_in_gb >= 100 && item.storage_quota_in_gb <= 102400)])
      )
    ])
    error_message = "must be between 100 and 102400"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.throughput_in_mibps >= 0.1)])
      )
    ])
    error_message = "must be at least 0.1"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (alltrue([for item in item.export_policy_rule : (item.rule_index >= 1 && item.rule_index <= 5)]))])
      )
    ])
    error_message = "must be between 1 and 5"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (alltrue([for item in item.export_policy_rule : (length(item.allowed_clients) > 0)]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.tags == null || (length(item.tags) <= 50))])
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.network_features == null || (contains(["Basic", "Basic_Standard", "Standard", "Standard_Basic"], item.network_features)))])
      )
    ])
    error_message = "must be one of: \"Basic\", \"Basic_Standard\", \"Standard\", \"Standard_Basic\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.data_protection_replication == null || (item.data_protection_replication.endpoint_type == null || (contains(["dst", "src"], item.data_protection_replication.endpoint_type))))])
      )
    ])
    error_message = "must be one of: \"dst\", \"src\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.data_protection_replication == null || (length(trimspace(item.data_protection_replication.remote_volume_location)) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.data_protection_replication == null || (can(regex("^(/[^/]+/[^/]+)+$", item.data_protection_replication.remote_volume_resource_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.data_protection_replication == null || (contains(["10minutes", "daily", "hourly"], item.data_protection_replication.replication_frequency)))])
      )
    ])
    error_message = "must be one of: \"10minutes\", \"daily\", \"hourly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.data_protection_snapshot_policy == null || (can(regex("^(/[^/]+/[^/]+)+$", item.data_protection_snapshot_policy.snapshot_policy_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.encryption_key_source == null || (contains(["Microsoft.KeyVault", "Microsoft.NetApp"], item.encryption_key_source)))])
      )
    ])
    error_message = "must be one of: \"Microsoft.KeyVault\", \"Microsoft.NetApp\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volume_group_sap_hanas : (
        alltrue([for item in v.volume : (item.key_vault_private_endpoint_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.key_vault_private_endpoint_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

