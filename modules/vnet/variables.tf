variable "name" {
  description = "The name of the virtual network."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the virtual network."
  type        = string
}

variable "location" {
  description = "The Azure region where the virtual network will be created."
  type        = string
}

variable "address_space" {
  description = "The address space that is used by the virtual network. One or more address blocks."
  type        = list(string)
}

variable "dns_servers" {
  description = "List of DNS servers IP addresses to use with the virtual network."
  type        = list(string)
  default     = []
}

variable "subnets" {
  description = "List of subnet objects to create within the virtual network."
  type = list(object({
    name             = string
    address_prefixes = list(string)
    delegation = optional(object({
      name = string
      service_delegation = object({
        name    = string
        actions = optional(list(string))
      })
    }))
  }))
  default = []
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default     = {}
}
