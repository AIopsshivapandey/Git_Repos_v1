resource "azurerm_public_ip" "public_ip" {
for_each = var.pip-child-var

  name                = each.value.pip_name
  resource_group_name = each.value.pip_rg_name
  location            = each.value.pip_location 
  allocation_method   = each.value.pip_allocation_method
}