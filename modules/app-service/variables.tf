variable "name" {
  description = "The name of the App Service."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the App Service."
  type        = string
}

variable "location" {
  description = "The Azure region where the App Service will be created."
  type        = string
}

variable "os_type" {
  description = "The OS type for the App Service Plan. Possible values are Linux or Windows."
  type        = string
  default     = "Linux"

  validation {
    condition     = contains(["Linux", "Windows"], var.os_type)
    error_message = "os_type must be either 'Linux' or 'Windows'."
  }
}

variable "sku_name" {
  description = "The SKU name for the App Service Plan (e.g. F1, B1, B2, S1, P1v2)."
  type        = string
  default     = "B1"
}

variable "https_only" {
  description = "Whether the App Service should only accept HTTPS traffic."
  type        = bool
  default     = true
}

variable "application_stack" {
  description = "Application stack configuration. Keys depend on os_type."
  type        = map(string)
  default     = null
}

variable "app_settings" {
  description = "A map of key-value pairs of App Settings for the App Service."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default     = {}
}
