variable "networkflowmonitor_monitors" {
  description = <<EOT
Map of networkflowmonitor_monitors, attributes below
Required:
    - monitor_name
    - scope_arn
Optional:
    - region
    - tags
    - local_resource (block):
        - identifier (required)
        - type (required)
    - remote_resource (block):
        - identifier (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    monitor_name = string
    scope_arn    = string
    region       = optional(string)
    tags         = optional(map(string))
    local_resource = optional(list(object({
      identifier = string
      type       = string
    })))
    remote_resource = optional(list(object({
      identifier = string
      type       = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

