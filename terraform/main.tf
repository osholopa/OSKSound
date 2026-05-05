resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_container" "container" {
  name                  = var.container_name
  storage_account_name  = azurerm_storage_account.storage.name
  container_access_type = "blob"
}

resource "azurerm_storage_blob" "song" {
  depends_on              = [azurerm_storage_container.container]
  name                   = "Into the void.mp3"
  storage_account_name   = azurerm_storage_account.storage.name
  storage_container_name = azurerm_storage_container.container.name
  type                   = "Block"
  source                 = "../files/Into the void.mp3"
}

resource "azurerm_service_plan" "plan" {
  name                = "music-player-plan"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "Y1"
}

resource "null_resource" "zip_function" {
  provisioner "local-exec" {
    command = "cd ${path.module}/../function && zip -r function.zip ."
  }
  triggers = {
    always_run = "${timestamp()}"
  }
}

resource "azurerm_linux_function_app" "function" {
  name                = var.function_app_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id     = azurerm_service_plan.plan.id
  storage_account_name       = azurerm_storage_account.storage.name
  storage_account_access_key = azurerm_storage_account.storage.primary_access_key
  zip_deploy_file            = "${path.module}/../function/function.zip"

  site_config {
    application_stack {
      python_version = "3.9"
    }
  }

  app_settings = {
    STORAGE_ACCOUNT = azurerm_storage_account.storage.name
  }

  depends_on = [null_resource.zip_function]
}