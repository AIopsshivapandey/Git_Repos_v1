### required data block
data "azurerm_subnet" "subnet_data" {
  for_each = var.nic-child-var
  name                 = each.value.data_name
  virtual_network_name = each.value.nic_vnet_name
  resource_group_name  = each.value.nic_rg_name
}

data "azurerm_public_ip" "public_data"{
  for_each = var.nic-child-var

  name = each.value.data_name
  resource_group_name = each.value.nic_rg_name
}

resource "azurerm_network_interface" "network_interface" {
  for_each = var.nic-child-var
  name                = each.value.nic_name
  location            = each.value. nic_location
  resource_group_name = each.value. nic_rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet_data[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.public_data[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}