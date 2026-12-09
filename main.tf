resource "azurerm_advisor_suppression" "advisor_suppressions" {
  for_each = var.advisor_suppressions

  name              = each.value.name
  recommendation_id = each.value.recommendation_id
  resource_id       = each.value.resource_id
  ttl               = each.value.ttl

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

