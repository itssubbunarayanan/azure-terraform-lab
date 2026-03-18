# -------------------------------------------------------
# Networking — VNet, Subnet, NSG
# -------------------------------------------------------

# --- Resource Group ---

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# --- Virtual Network ---

resource "azurerm_virtual_network" "main" {
  name                = "vnet-${var.environment}-001"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = var.vnet_address_space

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

# --- Subnet ---

resource "azurerm_subnet" "main" {
  name                 = "snet-${var.environment}-001"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = var.subnet_address_prefixes
}

# --- Network Security Group ---
# Allows inbound SSH (TCP/22) from any source.
# In production, restrict source_address_prefix to a known CIDR.

resource "azurerm_network_security_group" "main" {
  name                = "nsg-${var.environment}-001"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  tags = merge(var.tags, {
    Environment = var.environment
  })
}

resource "azurerm_network_security_rule" "allow_ssh" {
  name                        = "Allow-SSH-Inbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.main.name
  network_security_group_name = azurerm_network_security_group.main.name
}

# Associate NSG at the subnet level so all NICs in the
# subnet inherit the rules automatically.

resource "azurerm_subnet_network_security_group_association" "main" {
  subnet_id                 = azurerm_subnet.main.id
  network_security_group_id = azurerm_network_security_group.main.id
}
