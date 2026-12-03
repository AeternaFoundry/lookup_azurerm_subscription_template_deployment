variable "subscription_template_deployment_lookup" {
  description = <<EOT
Map of subscription_template_deployment_lookup, attributes below
Required:
    - name
EOT

  type = map(object({
    name = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.subscription_template_deployment_lookup : (
        can(regex("^([a-zA-Z0-9-._\\(\\)]){1,}?$", v.name))
      )
    ])
    error_message = "[from validate.TemplateDeploymentName: must match ^([a-zA-Z0-9-._\\(\\)]){1,}?$]"
  }
}

