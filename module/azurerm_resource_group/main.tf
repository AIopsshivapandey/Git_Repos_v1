resource "azurerm_resource_group" "resurce_group" {
  for_each = var.rg-child-var
  name = each.value.rg_name
  location = each.value.rg_location

}