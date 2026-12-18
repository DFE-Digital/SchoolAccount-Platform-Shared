data "azurerm_client_config" "current" {}

locals {
  # Built rather than read through the azurerm_log_analytics_workspace data source, which also reads
  # the workspace's shared keys into state and into the plan that CI uploads as an artifact.
  log_analytics_workspace_id = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.OperationalInsights/workspaces/${var.log_analytics_workspace_name}"

  # Built rather than read through the azurerm_storage_account data source, which also reads the
  # account's access keys into state and into the plan that CI uploads as an artifact.
  storage_account_id = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.resource_group_name}/providers/Microsoft.Storage/storageAccounts/${var.storage_account_name}"
}

resource "azurerm_application_insights" "shared" {
  name                = var.application_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = local.log_analytics_workspace_id

  tags = merge(var.tags, {
    "Telemetry" = "Server"
  })

  lifecycle {
    prevent_destroy = true
  }
}

# Browser (client-side) telemetry is kept in its own Application Insights
# resource because its connection string is shipped to every browser and is
# effectively public. Keeping it separate means server telemetry can't be
# spoofed or polluted through it, and the daily cap limits the cost of abuse.
resource "azurerm_application_insights" "shared_browser" {
  name                = var.shared_browser_application_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = local.log_analytics_workspace_id

  # The JavaScript SDK can only send with the connection string, so local
  # (key-based) authentication must stay enabled on this resource.
  local_authentication_enabled = true

  daily_data_cap_in_gb                 = var.shared_browser_application_insights_daily_data_cap_in_gb
  daily_data_cap_notifications_enabled = true

  tags = merge(var.tags, {
    "Telemetry" = "Browser"
  })

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_container" "shared" {
  for_each = var.storage_containers

  name                  = each.value
  storage_account_id    = local.storage_account_id
  container_access_type = "private"

  lifecycle {
    prevent_destroy = true
  }
}
