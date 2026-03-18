# -------------------------------------------------------
# Compute — Public IPs, NICs, Linux VMs
# -------------------------------------------------------
# Uses for_each over a generated set of zero-padded indices
# so that additions/removals in the middle don't force
# recreation of unrelated VMs (unlike count).
# -------------------------------------------------------

locals {
  # Build a map like { "001" = 1, "002" = 2, ... }
  vm_indices = {
    for i in range(1, var.vm_count + 1) :
    format("%03d", i) => i
  }
}

# --- Public IPs (Static, Standard SKU) ---

resource "azurerm_public_ip" "vm" {
  for_each            = local.vm_indices
  name                = "pip-${var.environment}-${each.key}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# --- Network Interfaces ---

resource "azurerm_network_interface" "vm" {
  for_each            = local.vm_indices
  name                = "nic-${var.environment}-${each.key}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  ip_configuration {
    name                          = "ipconfig-primary"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.vm[each.key].id
  }

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# --- Linux Virtual Machines ---

resource "azurerm_linux_virtual_machine" "vm" {
  for_each                        = local.vm_indices
  name                            = "vm-${var.environment}-${each.key}"
  location                        = azurerm_resource_group.main.location
  resource_group_name             = azurerm_resource_group.main.name
  size                            = var.vm_size
  admin_username                  = var.admin_username
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.vm[each.key].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  os_disk {
    name                 = "osdisk-${var.environment}-${each.key}"
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = "latest"
  }

  tags = merge(var.tags, {
    Environment = var.environment
    Role        = "linux-vm"
  })
}
