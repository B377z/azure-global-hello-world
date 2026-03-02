# =============================================================================
# REGIONAL WEB APPLICATION MODULE
# =============================================================================
# This module creates all infrastructure for a web server in a single region:
# - Virtual Network with subnet
# - Network Security Group (allows HTTP/HTTPS/SSH)
# - Linux VM with Nginx serving a custom "Hello World" message
# - Public IP for global load balancer to route to
# =============================================================================

# -----------------------------------------------------------------------------
# Virtual Network
# Creates an isolated network for this region's resources
# -----------------------------------------------------------------------------
resource "azurerm_virtual_network" "vnet" {
    name                = "${var.naming_prefix}-vnet"
    location            = var.location
    resource_group_name = var.resource_group_name
    address_space       = [var.vnet_address_space]
}

# -----------------------------------------------------------------------------
# Public Subnet (DMZ)
# For public web server and NAT Gateway
# Keeping original name "public_subnet_a" to avoid recreating existing resources
# -----------------------------------------------------------------------------
resource "azurerm_subnet" "public_subnet_a" {
    name                 = "snet-public-a"
    resource_group_name  = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = [var.public_subnet_a_prefix]
}

/*resource "azurerm_subnet" "public_subnet_b" {
    name                 = "snet-public-b"
    resource_group_name  = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes     = [var.public_subnet_b_prefix]
}*/

# -----------------------------------------------------------------------------
# Network Security Group
# Firewall rules allowing web traffic (HTTP/HTTPS) and management (SSH)
# -----------------------------------------------------------------------------
resource "azurerm_network_security_group" "nsg" {
  name                = "${var.naming_prefix}-nsg"
  location            = var.location
  resource_group_name = var.resource_group_name

  # Allow SSH for management
  security_rule {
    name                       = "AllowSSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # Allow HTTP traffic (port 80)
  security_rule {
    name                       = "AllowHTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # Allow HTTPS traffic (port 443)
  security_rule {
    name                       = "AllowHTTPS"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = var.tags
}

# -----------------------------------------------------------------------------
# Public IP Address
# Static IP needed for Traffic Manager endpoint
# Must be Standard SKU for Traffic Manager compatibility
# -----------------------------------------------------------------------------
resource "azurerm_public_ip" "pip" {
  name                = "${var.naming_prefix}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  domain_name_label   = var.dns_label # Creates a DNS name like: <label>.canadacentral.cloudapp.azure.com

  tags = var.tags
}

# -----------------------------------------------------------------------------
# Network Interface
# Connects the VM to the subnet and associates the public IP
# -----------------------------------------------------------------------------
resource "azurerm_network_interface" "nic" {
  name                = "${var.naming_prefix}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.public_subnet_a.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip.id
  }

  tags = var.tags
}

# Associate NSG with the network interface
resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}

# -----------------------------------------------------------------------------
# Linux Virtual Machine
# Ubuntu VM with cloud-init to install Nginx and serve custom HTML
# -----------------------------------------------------------------------------
resource "azurerm_linux_virtual_machine" "vm" {
  name                = "${var.naming_prefix}-vm"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username

  # Disable password authentication - SSH key only
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  # SSH public key for authentication
  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  # OS disk configuration
  os_disk {
    name                 = "${var.naming_prefix}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  # Ubuntu 22.04 LTS image
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  # Cloud-init script to configure the web server
  # This runs on first boot and installs/configures Nginx
  custom_data = base64encode(templatefile("${path.module}/cloud-init.yaml", {
    hello_message = var.hello_message
    region_name   = var.region_display_name
  }))

  tags = var.tags
}