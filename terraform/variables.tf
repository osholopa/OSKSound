variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "music-player-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "swedencentral"
}

variable "storage_account_name" {
  description = "Name of the storage account"
  type        = string
  default     = "osksoundstorage"
}

variable "container_name" {
  description = "Name of the blob container"
  type        = string
  default     = "songs"
}

variable "function_app_name" {
  description = "Name of the function app"
  type        = string
  default     = "osksound"
}