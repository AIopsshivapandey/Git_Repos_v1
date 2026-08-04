resource "azurerm_subnet" "virtual_subnet" {
for_each = var.subnet-child-var

  name                 = each.value.subnet_name
  resource_group_name  = each.value.subnet_rg_name
  virtual_network_name = each.value.subnet_vnet_name
  address_prefixes     = each.value.subnet_address_prefixes
}
