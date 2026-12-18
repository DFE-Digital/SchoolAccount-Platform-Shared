# Brings the blob containers created by the SchoolAccount-DevOps shared ARM template (and by hand)
# under Terraform in each environment. Remove this file once the import has been applied everywhere.
import {
  for_each = var.storage_containers
  to       = azurerm_storage_container.shared[each.value]
  id       = "${data.azurerm_storage_account.shared.id}/blobServices/default/containers/${each.value}"
}
