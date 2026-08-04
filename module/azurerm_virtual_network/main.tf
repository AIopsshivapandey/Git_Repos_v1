resource "azurerm_virtual_network" "virtual_network" {
  for_each = var.vnet-child-var
  name                = each.value.vnet_name
  location            = each.value.vnet_location
  resource_group_name = each.value.vnet_rg_name
  address_space       = each.value.vnet_address_space
}