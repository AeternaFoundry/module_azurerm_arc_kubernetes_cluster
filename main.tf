resource "azurerm_arc_kubernetes_cluster" "arc_kubernetes_clusters" {
  for_each = var.arc_kubernetes_clusters

  agent_public_key_certificate = each.value.agent_public_key_certificate
  location                     = each.value.location
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  tags                         = each.value.tags

  identity {
    type = each.value.identity.type
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

